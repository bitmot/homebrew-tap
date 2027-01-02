# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.85"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.85/bitmot-macos-arm64.tar.gz"
      sha256 "c67d9dbe23badc24e30dc67e01e01bc69c577c0e97ffe1a375bbbee558ce3ccd"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.85/bitmot-macos-x86_64.tar.gz"
      sha256 "e3b5badf813dc09649bb69a089241333b6801cd05d251d73ceaa6f8665d20cd0"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.85/bitmot-linux-aarch64.tar.gz"
      sha256 "91bae39b4d4eac85410bc4cb8faf697c1cd99892ba014e3258cdbdc483484b85"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.85/bitmot-linux-x86_64.tar.gz"
      sha256 "693ced8995972ff44d37ddb21a077191cb90ba5ee68df809053ce770d7a896e4"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
