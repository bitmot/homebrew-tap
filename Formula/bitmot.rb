# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.84"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.84/bitmot-macos-arm64.tar.gz"
      sha256 "34700b7cf6d317b5983544f7a2b9dbce9b312bf652c90421f2f76270a9cb3d37"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.84/bitmot-macos-x86_64.tar.gz"
      sha256 "5a34f5870353fee57c83910b02c27ec4d42ae3b952505c2d42fd274ff9de3a12"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.84/bitmot-linux-aarch64.tar.gz"
      sha256 "09754445ea1ae931e66978bd30fb4882dcc1d5dc4e8c3ef699db381421394708"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.84/bitmot-linux-x86_64.tar.gz"
      sha256 "5fa156c6096756f0b9b37966c971cb3bbd5187c0ceec38b743344d85fb63511f"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
