class UsageMonitor < Formula
  desc "Real-time Claude rate limit monitoring for AI coding agents"
  homepage "https://github.com/duchangkim/agentic-usage-monitor"
  version "0.0.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/duchangkim/agentic-usage-monitor/releases/download/v0.0.15/usage-monitor-darwin-arm64.tar.gz"
      sha256 "e71fdcf87e60e0f0b37f095232d7ce367592aa041261788a74002ff8611b9972"
    else
      url "https://github.com/duchangkim/agentic-usage-monitor/releases/download/v0.0.15/usage-monitor-darwin-x64.tar.gz"
      sha256 "f20c7be81bd56cb57df2dee5edee202e3bbd598843206961cb6027a9be1c3bd5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/duchangkim/agentic-usage-monitor/releases/download/v0.0.15/usage-monitor-linux-arm64.tar.gz"
      sha256 "692f5465854422cb5a00de9332091a77ed3ed28f4a6f1d91bb614ca7afb68d53"
    else
      url "https://github.com/duchangkim/agentic-usage-monitor/releases/download/v0.0.15/usage-monitor-linux-x64.tar.gz"
      sha256 "c2c1d336d0f6fa1d454ce80968a6870ceee6569538f3cbe2f7bc898f01c0d41f"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "usage-monitor-darwin-arm64" => "usage-monitor"
    elsif OS.mac?
      bin.install "usage-monitor-darwin-x64" => "usage-monitor"
    elsif Hardware::CPU.arm?
      bin.install "usage-monitor-linux-arm64" => "usage-monitor"
    else
      bin.install "usage-monitor-linux-x64" => "usage-monitor"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/usage-monitor --version")
  end
end
