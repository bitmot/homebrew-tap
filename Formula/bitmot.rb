# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.76"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.76/bitmot-macos-arm64.tar.gz"
      sha256 "59e4759fce80471fbd63447d2267d9ab5eeef654930dbb0c5a759db634bcaf44"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.76/bitmot-macos-x86_64.tar.gz"
      sha256 "38a756b868d5acbdff6c36409f2d336f54302dd7ff1ecaf202fd451cbe437bec"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.76/bitmot-linux-aarch64.tar.gz"
      sha256 "0b14a5ab2dce31966a7457826c57dcd3b7be41126f6aa226512935c95e06403a"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.76/bitmot-linux-x86_64.tar.gz"
      sha256 "cec750a333c760be4e7e8d8fefbf7324e8eb011f39b22b4da8a3cefbea26c75f"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
