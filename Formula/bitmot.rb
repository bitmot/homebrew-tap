# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.82"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.82/bitmot-macos-arm64.tar.gz"
      sha256 "b84261cc14f00eaf7d921916f475e4939ba5ce0871096b50659cfce2259f1bf9"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.82/bitmot-macos-x86_64.tar.gz"
      sha256 "dc369f22e3417acd694d9ffa5864c6314d1df686e2af8c582829f5e2f874b335"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.82/bitmot-linux-aarch64.tar.gz"
      sha256 "b96873f7d8315f71498dd6746c54af2d38c011cb05935fb5b618df6a69f72cbb"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.82/bitmot-linux-x86_64.tar.gz"
      sha256 "d358d75a01766374ca4daf1625c183c5bc3762da3a473d901bdd7676854326f9"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
