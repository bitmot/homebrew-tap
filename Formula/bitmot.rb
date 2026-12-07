# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.78"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.78/bitmot-macos-arm64.tar.gz"
      sha256 "16950f675db9032c70e930e83a5d895072264af2a2c16056adb84642ec21b98b"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.78/bitmot-macos-x86_64.tar.gz"
      sha256 "347ff443dcb1444bad3bcc311282e1620ec1695248cf72e8f097a29a260b6a59"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.78/bitmot-linux-aarch64.tar.gz"
      sha256 "b02ddf3031ab11f36f92ae96b9abb8329105b073c6d1f073849d34835122c898"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.78/bitmot-linux-x86_64.tar.gz"
      sha256 "e104909f303eaee91caff82e7caf7a39c2801bbba158d635925bdf0707b875ac"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
