class UsageMonitor < Formula
  desc "Real-time Claude rate limit monitoring for AI coding agents"
  homepage "https://github.com/duchangkim/agentic-usage-monitor"
  version "0.0.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/duchangkim/agentic-usage-monitor/releases/download/v0.0.16/usage-monitor-darwin-arm64.tar.gz"
      sha256 "0827e3213e70d2e05bbb4e19903c2834c3d5ede5c92126a64df5131b1b79fc38"
    else
      url "https://github.com/duchangkim/agentic-usage-monitor/releases/download/v0.0.16/usage-monitor-darwin-x64.tar.gz"
      sha256 "b5a1d7764618e8e65e0d62411db6182a2a21cd4208bfb1a90949ce80c40adeff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/duchangkim/agentic-usage-monitor/releases/download/v0.0.16/usage-monitor-linux-arm64.tar.gz"
      sha256 "c8fefd6efea212411b50466976b82fecda2242ab486eaf5c7fe6f2ad9cfc6f1c"
    else
      url "https://github.com/duchangkim/agentic-usage-monitor/releases/download/v0.0.16/usage-monitor-linux-x64.tar.gz"
      sha256 "b80ab38db85d43dabbcf3db17cf7cefbdb701dd36a452517c9a61ae60e945df2"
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
