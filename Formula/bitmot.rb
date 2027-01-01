# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.81"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.81/bitmot-macos-arm64.tar.gz"
      sha256 "accf7c08d25740ed2467640726b5b432d1bdc75a4f57abe7fea1c2b0a8b98359"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.81/bitmot-macos-x86_64.tar.gz"
      sha256 "1014b53b6c45997652c9bff9f8df64680adc62a6462d3f0a1bb0e2ae181d5d2c"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.81/bitmot-linux-aarch64.tar.gz"
      sha256 "9d615d3b673ccb6f4f99bbb15e1ad6d9160d0e4515ec2b950463bbd75cd96b19"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.81/bitmot-linux-x86_64.tar.gz"
      sha256 "e6da25431a805a1cf8136376a8adfc08fc7a957038a67e48d961cf9fa254127a"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
