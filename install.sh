#!/bin/sh
# Install the HireBrew CLI (macOS / Linux):
#   curl -fsSL https://hirebrew.io/install.sh | sh
#
# Optional environment variables:
#   HIREBREW_VERSION       Pin a specific version (e.g. 0.2.0 or cli-v0.2.0)
#   HIREBREW_INSTALL_DIR   Destination directory (default: $HOME/.local/bin)
#   HIREBREW_RELEASES_URL  Override GitHub Releases base URL
#
# In a terminal it ends by offering 'hirebrew setup' (connects the AI apps on this computer); without one it prints a hint.
set -eu

RELEASES_URL="${HIREBREW_RELEASES_URL:-https://github.com/npavlov/hirebrew-ai/releases}"
INSTALL_DIR="${HIREBREW_INSTALL_DIR:-${HOME}/.local/bin}"

say() {
  printf '%s\n' "$*"
}

die() {
  printf 'hirebrew install error: %s\n' "$*" >&2
  exit 1
}

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || die "required command not found: $1"
}

detect_os() {
  case "$(uname -s)" in
    Darwin) printf 'darwin' ;;
    Linux)  printf 'linux' ;;
    *)      die "unsupported OS: $(uname -s) (use install.ps1 on Windows)" ;;
  esac
}

detect_arch() {
  case "$(uname -m)" in
    x86_64|amd64)  printf 'amd64' ;;
    arm64|aarch64) printf 'arm64' ;;
    *)             die "unsupported architecture: $(uname -m)" ;;
  esac
}

resolve_tag() {
  if [ -n "${HIREBREW_VERSION:-}" ]; then
    case "$HIREBREW_VERSION" in
      cli-v*) printf '%s' "$HIREBREW_VERSION" ;;
      v*)     printf 'cli-%s' "$HIREBREW_VERSION" ;;
      *)      printf 'cli-v%s' "$HIREBREW_VERSION" ;;
    esac
    return
  fi

  loc="$(curl -fsSI "${RELEASES_URL}/latest" 2>/dev/null | tr -d '\r' | awk '/^[Ll]ocation:/ {print $2; exit}')"
  if [ -z "$loc" ]; then
    loc="$(curl -fsSL -o /dev/null -w '%{url_effective}' "${RELEASES_URL}/latest")"
  fi
  tag="${loc##*/tag/}"
  tag="${tag%%/*}"
  if [ -z "$tag" ] || [ "$tag" = "$loc" ]; then
    die "could not determine latest release tag from ${RELEASES_URL}/latest"
  fi
  printf '%s' "$tag"
}

sha256_file() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | awk '{print $1}'
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | awk '{print $1}'
  else
    die "neither sha256sum nor shasum found to verify download"
  fi
}

# offer_setup asks whether to run 'hirebrew setup' now (Enter means yes). It reads the answer from the terminal, because
# with 'curl | sh' standard input is the script; without a terminal (CI, a pipe to a file) it only prints a hint.
offer_setup() {
  if [ -t 1 ] && (exec </dev/tty) 2>/dev/null; then
    say ""
    printf 'Connect HireBrew to the AI apps on this computer now? [Y/n] '
    answer=""
    read -r answer </dev/tty || answer="n"
    case "$answer" in
      ""|y|Y|yes|Yes|YES)
        "$1" setup </dev/tty || say "Setup did not finish; run 'hirebrew setup' later."
        ;;
      *)
        say "Skipped. Run 'hirebrew setup' later to connect your AI apps."
        ;;
    esac
  else
    say "Run 'hirebrew setup' to connect HireBrew to the AI apps on this computer."
  fi
}

main() {
  need_cmd curl
  need_cmd tar
  need_cmd awk

  os="$(detect_os)"
  arch="$(detect_arch)"
  tag="$(resolve_tag)"
  ver="${tag#cli-}"
  ver="${ver#v}"

  archive="hirebrew_${ver}_${os}_${arch}.tar.gz"
  dl_base="${RELEASES_URL}/download/${tag}"

  tmpdir="$(mktemp -d)"
  trap 'rm -rf "$tmpdir"' EXIT

  say "Downloading hirebrew ${ver} (${os}/${arch})..."
  curl -fsSL "${dl_base}/checksums.txt" -o "${tmpdir}/checksums.txt"
  curl -fsSL "${dl_base}/${archive}" -o "${tmpdir}/${archive}"

  want_sum="$(awk -v f="$archive" '{name=$2; sub(/^\*/, "", name); if (name == f) {print tolower($1); exit}}' "${tmpdir}/checksums.txt")"
  [ -n "$want_sum" ] || die "checksum for ${archive} not found in checksums.txt"
  got_sum="$(sha256_file "${tmpdir}/${archive}" | tr '[:upper:]' '[:lower:]')"
  [ "$got_sum" = "$want_sum" ] || die "SHA-256 mismatch for ${archive}: got ${got_sum}, expected ${want_sum}"

  tar -xzf "${tmpdir}/${archive}" -C "$tmpdir" hirebrew
  mkdir -p "$INSTALL_DIR"

  tmpbin="${INSTALL_DIR}/.hirebrew.tmp.$$"
  cp "${tmpdir}/hirebrew" "$tmpbin"
  chmod 755 "$tmpbin"
  if [ "$os" = "darwin" ] && command -v xattr >/dev/null 2>&1; then
    xattr -d com.apple.quarantine "$tmpbin" >/dev/null 2>&1 || true
  fi
  mv -f "$tmpbin" "${INSTALL_DIR}/hirebrew"

  shown_dir="$INSTALL_DIR"
  case "$INSTALL_DIR" in "$HOME"/*) shown_dir="~${INSTALL_DIR#"$HOME"}" ;; esac
  say "Installed $("${INSTALL_DIR}/hirebrew" --version) to ${shown_dir}/hirebrew"

  case ":${PATH}:" in
    *":${INSTALL_DIR}:"*) ;;
    *)
      say ""
      say "Add ${INSTALL_DIR} to your PATH to run 'hirebrew' from anywhere:"
      say "  export PATH=\"${INSTALL_DIR}:\$PATH\""
      ;;
  esac

  say ""
  say "Next: run 'hirebrew login' to connect your HireBrew account."
  say "Updates install automatically (or run 'hirebrew update' anytime)."
  offer_setup "${INSTALL_DIR}/hirebrew"
}

main "$@"
