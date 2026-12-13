# typed: false
# frozen_string_literal: true

class Hirebrew < Formula
  desc "Thin terminal client for HireBrew MCP and OAuth 2.1"
  homepage "https://hirebrew.io/ai"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/npavlov/hirebrew-ai/releases/download/cli-v0.1.0/hirebrew_0.1.0_darwin_amd64.tar.gz"
      sha256 "cccaa7e0d83ac4bfa488967f380d0893874ead5f8e9748d3ddb748fa39e8c936"
    end
    if Hardware::CPU.arm?
      url "https://github.com/npavlov/hirebrew-ai/releases/download/cli-v0.1.0/hirebrew_0.1.0_darwin_arm64.tar.gz"
      sha256 "ab6dfcc3d0bc88906cfd64f92c196b7709c868ab7d1bc137617e29cbf3171627"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/npavlov/hirebrew-ai/releases/download/cli-v0.1.0/hirebrew_0.1.0_linux_amd64.tar.gz"
      sha256 "a041658dbf6489fdebb74dddbf2b17ebdb602ddb1e468ac2367d335fbcdf2e5d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/npavlov/hirebrew-ai/releases/download/cli-v0.1.0/hirebrew_0.1.0_linux_arm64.tar.gz"
      sha256 "588c2fb2f71395cbc723e5392c5ff5c211fb628c8d2d7c7e24a2ee79f5b984eb"
    end
  end

  def install
    bin.install "hirebrew"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hirebrew --version")
  end
end
