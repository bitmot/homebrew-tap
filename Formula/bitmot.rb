# Rendered by operations/homebrew/publish.sh from bitmot.rb.template; do not edit in the tap.
# The archives are the permanent versioned release URLs served by the gateway
# (io/io1/gateway/download/DownloadRoutesImpl.kt): a version's URL never changes bytes and is
# never deleted, so this formula keeps resolving after later releases.
class Bitmot < Formula
  desc "Publish local services to public io1.io URLs"
  homepage "https://bitmot.com"
  version "1.0.86"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.86/bitmot-macos-arm64.tar.gz"
      sha256 "fc3e6bae669968e17e9db03365d033f0ab380a521f58a9c26c9de6b0faad6006"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.86/bitmot-macos-x86_64.tar.gz"
      sha256 "df1513a053678c2e338f8dc8fb2d796ea361f1706819384503e1fe22c24868a9"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.86/bitmot-linux-aarch64.tar.gz"
      sha256 "fd869645d2a7685efff0c346344c0f8a3c91624911b4b2a87bd1582c0ec06ea5"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.86/bitmot-linux-x86_64.tar.gz"
      sha256 "8e73e67657a3305a6b014e674ddfc0af8e24e64d22f1dc7f9432def35e6a281f"
    end
  end

  def install
    bin.install "bitmot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitmot --version")
  end
end
