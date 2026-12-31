# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.80"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.80/bitmot-macos-arm64.tar.gz"
      sha256 "d7ac12da808b19f228b38093e9eec72dce769e5f716e694c409b11014a8f1f82"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.80/bitmot-macos-x86_64.tar.gz"
      sha256 "144f49d335f9bb04bb81b90d31c897e4c92d6ecd0b461c02f65db34940bc12cd"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.80/bitmot-linux-aarch64.tar.gz"
      sha256 "31fa5e329457f07be958ce3efddbdbd8208c7388f30ebba0d79e1470c5a48ae4"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.80/bitmot-linux-x86_64.tar.gz"
      sha256 "413b26975e676700feb029c15f6c293056b5d89ea01e20dbcd49915f55801dbc"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
