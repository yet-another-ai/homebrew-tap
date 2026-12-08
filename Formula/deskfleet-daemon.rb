class DeskfleetDaemon < Formula
  desc "Headless DeskFleet machine daemon"
  homepage "https://www.deskfleet.org/"
  version "0.30.1"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/yet-another-ai/deskfleet/releases/download/v#{version}/deskfleet-macos-arm64.tar.gz"
      sha256 "c69db1319a9ccbe445722018b68babbf4b9b7ebb5270f76d4e3ecd581276666a"
    end

    on_intel do
      url "https://github.com/yet-another-ai/deskfleet/releases/download/v#{version}/deskfleet-macos-x64.tar.gz"
      sha256 "840ea64c73356f4e774a17888f3334c97dd564c0d7901fcc3eaa593ac3a84508"
    end
  end

  livecheck do
    url "https://github.com/yet-another-ai/deskfleet/releases/latest"
    strategy :github_latest
  end

  def install
    bin.install "deskfleet-daemon"
  end

  service do
    run [opt_bin/"deskfleet-daemon"]
    keep_alive true
    working_dir var
    log_path var/"log/deskfleet-daemon.log"
    error_log_path var/"log/deskfleet-daemon.log"
  end

  def caveats
    <<~EOS
      The daemon stores machine data under ~/.deskfleet by default
      (override with DESKFLEET_DAEMON_DIRECTORY). Enroll the machine before
      relying on brew services; see:
        https://github.com/yet-another-ai/deskfleet/blob/main/apps/daemon/README.md

      Start in the foreground:
        deskfleet-daemon

      Or manage with Homebrew services:
        brew services start yet-another-ai/tap/deskfleet-daemon
    EOS
  end

  test do
    assert_match '"runtime"', shell_output("#{bin}/deskfleet-daemon --info")
  end
end
