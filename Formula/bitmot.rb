# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.79"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.79/bitmot-macos-arm64.tar.gz"
      sha256 "49ef6c482360383e52f5be1972772f1ff7a0c9f3fb05bd8501fe64800f121d0c"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.79/bitmot-macos-x86_64.tar.gz"
      sha256 "979e84b8fdf55422a5e00a94fafb7202b11bdffcce3a15cf6bed4fabb5b907c5"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.79/bitmot-linux-aarch64.tar.gz"
      sha256 "0569b0947a73e1c611296adb834df109e5c41859e2919b844938abe26d0163cd"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.79/bitmot-linux-x86_64.tar.gz"
      sha256 "4fa774ff4e6ebd40c238e3ab21fdbd8a1b17749a61c6e6ea2dcd439e841aa272"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
