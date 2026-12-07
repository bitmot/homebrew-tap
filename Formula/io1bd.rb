# Rendered by operations/homebrew/publish.sh from io1bd.rb.template; do not edit in the tap.
# io1bd is the io1 build server: its own crate and binary (not a bitmot multi-call copy),
# fronted by io1d as an ordinary loopback proxy target. Sites are console Projects; their
# recipes arrive by desired-state push, so there is no per-site configuration to write.
class Io1bd < Formula
  desc "Build server for io1: builds and serves sites whose recipes live in console Projects"
  homepage "https://bitmot.com"
  version "1.0.78"
  license "MIT"

  on_macos do
    # The macOS floor every Bitmot artifact shares (MACOS_DEVELOPER_ID_SIGNING.md D14); inside
    # on_macos so the formula keeps its Linux support.
    depends_on macos: :sonoma
    on_arm do
      url "https://bitmot.com/download/releases/1.0.78/io1bd-macos-arm64.tar.gz"
      sha256 "b662b3af5c82d2e423fca41bdc6db355ea145f1f101ce4335aaf75bbc9236c50"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.78/io1bd-macos-x86_64.tar.gz"
      sha256 "7a94b35911ea72e181174d1b65c355862c6624de0e62092306c2e65daa1a432e"
    end
  end

  on_linux do
    on_arm do
      url "https://bitmot.com/download/releases/1.0.78/io1bd-linux-aarch64.tar.gz"
      sha256 "f165ee4130e3ea61b8c847a2afe8cca9de94cafa099b1b98dd68f8c0ca5337c6"
    end
    on_intel do
      url "https://bitmot.com/download/releases/1.0.78/io1bd-linux-x86_64.tar.gz"
      sha256 "ea98f64b5143d36dba93a3c2e496c668755e07c17b160084590e8751f3ea3ddd"
    end
  end

  def install
    bin.install "io1bd"
    (etc/"io1bd").mkpath
  end

  # Runs as the invoking user (brew services default). Builds need git and a BuildKit-capable
  # docker on the host; `io1bd check` verifies the arrangement.
  service do
    run [opt_bin/"io1bd", "run", "--config-dir", etc/"io1bd"]
    keep_alive true
    log_path var/"log/io1bd.log"
    error_log_path var/"log/io1bd.log"
    working_dir var
  end

  def caveats
    <<~EOS
      io1bd carries no per-site configuration: every build site is a console Project, and its
      recipe arrives by the gateway's desired-state push through the io1d forward. Point each
      site's /etc/io1d publication at this server (io1bd migrate translates an existing io1d
      build setup and prints the console checklist), review #{etc}/io1bd/io1bd.conf for the
      node-scope settings (report-up identity, resource policy), then:

        io1bd check --config-dir #{etc}/io1bd
        brew services start io1bd

      Builds need git and docker (BuildKit) installed.

      Guide: https://docs.bitmot.com
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/io1bd --version")
  end
end
