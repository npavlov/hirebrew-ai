# Install the HireBrew CLI (Windows PowerShell):
#   irm https://hirebrew.io/install.ps1 | iex
#
# Optional environment variables:
#   $env:HIREBREW_VERSION       Pin a specific version (e.g. 0.2.0 or cli-v0.2.0)
#   $env:HIREBREW_INSTALL_DIR   Destination directory (default: $env:LOCALAPPDATA\hirebrew\bin)
#   $env:HIREBREW_RELEASES_URL  Override GitHub Releases base URL
#
# In an interactive console it ends by offering 'hirebrew setup' (connects the AI apps on this computer); without one
# (CI, redirected input) it prints a hint.
$ErrorActionPreference = 'Stop'

$ReleasesUrl = if ($env:HIREBREW_RELEASES_URL) { $env:HIREBREW_RELEASES_URL.TrimEnd('/') } else { 'https://github.com/npavlov/hirebrew-ai/releases' }
$InstallDir = if ($env:HIREBREW_INSTALL_DIR) { $env:HIREBREW_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA 'hirebrew\bin' }

function Resolve-ReleaseTag {
  if ($env:HIREBREW_VERSION) {
    $v = $env:HIREBREW_VERSION.Trim()
    if ($v.StartsWith('cli-v')) { return $v }
    if ($v.StartsWith('v')) { return "cli-$v" }
    return "cli-v$v"
  }
  $latestUrl = "$ReleasesUrl/latest"
  $req = [System.Net.HttpWebRequest]::Create($latestUrl)
  $req.Method = 'HEAD'
  $req.AllowAutoRedirect = $false
  $resp = $req.GetResponse()
  try {
    $loc = $resp.Headers['Location']
  } finally {
    $resp.Close()
  }
  if (-not $loc -or $loc -notmatch '/tag/([^/]+)') {
    throw "Could not determine latest release tag from $latestUrl"
  }
  return $Matches[1]
}

$tag = Resolve-ReleaseTag
$ver = $tag -replace '^cli-', '' -replace '^v', ''
$archive = "hirebrew_${ver}_windows_amd64.zip"
$dlBase = "$ReleasesUrl/download/$tag"

$tmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("hirebrew-install-" + [System.Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmpDir | Out-Null

try {
  Write-Host "Downloading hirebrew $ver (windows/amd64)..."
  $checksumPath = Join-Path $tmpDir 'checksums.txt'
  $archivePath = Join-Path $tmpDir $archive
  Invoke-WebRequest -UseBasicParsing -Uri "$dlBase/checksums.txt" -OutFile $checksumPath
  Invoke-WebRequest -UseBasicParsing -Uri "$dlBase/$archive" -OutFile $archivePath

  $wantHash = $null
  foreach ($line in Get-Content $checksumPath) {
    $parts = ($line.Trim() -split '\s+')
    if ($parts.Length -ge 2 -and $parts[1].TrimStart('*') -eq $archive) {
      $wantHash = $parts[0].ToLowerInvariant()
      break
    }
  }
  if (-not $wantHash) {
    throw "Checksum for $archive not found in checksums.txt"
  }
  $gotHash = (Get-FileHash -Path $archivePath -Algorithm SHA256).Hash.ToLowerInvariant()
  if ($gotHash -ne $wantHash) {
    throw "SHA-256 mismatch for ${archive}: got $gotHash, expected $wantHash"
  }

  $extractDir = Join-Path $tmpDir 'extract'
  Expand-Archive -Path $archivePath -DestinationPath $extractDir -Force
  New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
  $target = Join-Path $InstallDir 'hirebrew.exe'
  Move-Item -Path (Join-Path $extractDir 'hirebrew.exe') -Destination $target -Force

  $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
  $entries = if ($userPath) { $userPath -split ';' } else { @() }
  if ($entries -notcontains $InstallDir) {
    $newPath = if ($userPath) { "$userPath;$InstallDir" } else { $InstallDir }
    [Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
    $env:Path = "$env:Path;$InstallDir"
    Write-Host "Added $InstallDir to your user PATH."
  }

  $installed = & $target --version
  Write-Host "Installed $installed to $target"
  Write-Host ""
  Write-Host "Next: run 'hirebrew login' to connect your HireBrew account."
  Write-Host "Updates install automatically (or run 'hirebrew update' anytime)."
  Write-Host ""
  if ([Environment]::UserInteractive -and -not [Console]::IsInputRedirected -and -not $env:CI) {
    $answer = Read-Host "Connect HireBrew to the AI apps on this computer now (hirebrew setup)? [Y/n]"
    if ($answer -eq '' -or $answer -match '^(?i)(y|yes)$') {
      & $target setup
      if ($LASTEXITCODE -ne 0) { Write-Host "Setup did not finish; run 'hirebrew setup' later." }
    } else {
      Write-Host "Skipped. Run 'hirebrew setup' later to connect your AI apps."
    }
  } else {
    Write-Host "Run 'hirebrew setup' to connect HireBrew to the AI apps on this computer."
  }
} finally {
  Remove-Item -Recurse -Force $tmpDir -ErrorAction SilentlyContinue
}
