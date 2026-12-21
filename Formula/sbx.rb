# Homebrew formula for SHE BASH Sandbox, rendered by scripts/package.sh
# (which fills in the version and the tarball's sha256) and published to the
# tap with each release. It installs the release tarball's signed binaries
# and guest.
class Sbx < Formula
  desc "Run coding agents in microVM sandboxes"
  homepage "https://github.com/shebashio/sandbox"
  url "https://github.com/shebashio/sandbox/releases/download/v0.4.0/sbx-0.4.0-darwin-arm64.tar.gz"
  sha256 "02cbf56af3d5a07093939a99a053b8f8759b85a55479ce6b5ff7edf80970ac23"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "bin/sbx", "bin/sbxd", "bin/git-remote-sbx"
    (share/"sbx/guest").install Dir["share/sbx/guest/*"]
  end

  service do
    run [opt_bin/"sbxd"]
    keep_alive successful_exit: false
    log_path var/"log/sbxd.log"
    error_log_path var/"log/sbxd.log"
  end

  def caveats
    <<~EOS
      Start the daemon now and at login:
        brew services start sbx
      or, equivalently, with sbx's own launchd agent:
        sbx daemon install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sbx --version")
    assert_match version.to_s, shell_output("#{bin}/sbxd --version")
    assert_match "io.shebash.sbxd", shell_output("#{bin}/sbx daemon install --print")
  end
end
