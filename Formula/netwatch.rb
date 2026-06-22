class Netwatch < Formula
  desc "Chrome DevTools Protocol CLI — network traffic and page state as NDJSON"
  homepage "https://github.com/wailbentafat/netwatch"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/wailbentafat/netwatch/releases/download/v#{version}/netwatch-macos-x64"
      sha256 "PLACEHOLDER_MACOS_X64"
    end

    on_arm do
      url "https://github.com/wailbentafat/netwatch/releases/download/v#{version}/netwatch-macos-arm64"
      sha256 "PLACEHOLDER_MACOS_ARM64"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wailbentafat/netwatch/releases/download/v#{version}/netwatch-linux-x64"
      sha256 "PLACEHOLDER_LINUX_X64"
    end
  end

  def install
    bin.install Dir["netwatch-*"].first => "netwatch"
  end

  test do
    system "#{bin}/netwatch", "--version"
  end
end
