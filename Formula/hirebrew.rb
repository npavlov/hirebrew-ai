# typed: false
# frozen_string_literal: true

class Hirebrew < Formula
  desc "Thin terminal client for HireBrew MCP and OAuth 2.1"
  homepage "https://hirebrew.io/ai"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/npavlov/hirebrew-ai/releases/download/cli-v0.2.0/hirebrew_0.2.0_darwin_amd64.tar.gz"
      sha256 "17cccb93835e8cd4afce15c0ce41687a7f51c0b9bd080b0e7f7c7a015c7a0256"
    end
    if Hardware::CPU.arm?
      url "https://github.com/npavlov/hirebrew-ai/releases/download/cli-v0.2.0/hirebrew_0.2.0_darwin_arm64.tar.gz"
      sha256 "05930dc77951dde81b0dd0e100d75e479ab3b2b48aefb10c4a781e4f60ca60e5"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/npavlov/hirebrew-ai/releases/download/cli-v0.2.0/hirebrew_0.2.0_linux_amd64.tar.gz"
      sha256 "91c5f4f19e5a1e7b452629774f0301a6580c41aa5928fc03a7fa3a123a1b029d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/npavlov/hirebrew-ai/releases/download/cli-v0.2.0/hirebrew_0.2.0_linux_arm64.tar.gz"
      sha256 "27b11f8addcb0e868538b89ab8abd6b1643beab72dceb35f32c51dcc313634b8"
    end
  end

  def install
    bin.install "hirebrew"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hirebrew --version")
  end
end
