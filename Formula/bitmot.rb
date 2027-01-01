# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.83"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.83/bitmot-macos-arm64.tar.gz"
      sha256 "955db88509c706e44d86d076ba1fa89c65c181b4a5d8b205265ad36920bd40e4"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.83/bitmot-macos-x86_64.tar.gz"
      sha256 "23f5f28258d5eecca3025c37668efa6dd7de26e03405f2d6fcc022a26474f3e0"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.83/bitmot-linux-aarch64.tar.gz"
      sha256 "366d13685cbf316d625577e06a408f19f5f4dc077c691e7522486b32bddad6d0"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.83/bitmot-linux-x86_64.tar.gz"
      sha256 "0d4cbdc5e1ad8777c4aca3e1632a34ea79860956f71496e80601aff389025df3"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
