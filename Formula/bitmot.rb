# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.77"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.77/bitmot-macos-arm64.tar.gz"
      sha256 "cedfb1dc02418011ddb14e46441765893d7c539130d7cdd95b5ae02ca401efe4"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.77/bitmot-macos-x86_64.tar.gz"
      sha256 "2c11a28f718040f16c0eb75783513be41a256f062b995b07c7c3bb909e6fbfea"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.77/bitmot-linux-aarch64.tar.gz"
      sha256 "df6f6b81133a05794e0054f43045fd7ca9bf329d9693cce528fd0d621a9de7b4"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.77/bitmot-linux-x86_64.tar.gz"
      sha256 "d5aa9843e81e5b6e56c052520d9a858417d88fdb1179a5b38b87d5cfc26c7b00"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
