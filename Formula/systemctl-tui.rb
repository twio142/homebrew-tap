class SystemctlTui < Formula
  desc "Fast, simple TUI for interacting with systemd services and their logs"
  homepage "https://github.com/rgwood/systemctl-tui"
  url "https://github.com/rgwood/systemctl-tui/archive/refs/tags/v0.9.2.tar.gz"
  sha256 "228a9337600350d26a1f17239f1666a348f7fd3df4f5dcc6bd43a1666a532207"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/twio142/homebrew-tap/releases/download/systemctl-tui-v0.9.2"
    sha256 cellar: :any, x86_64_linux: "307ec443b9884bac66cf8cfb9383c37601e7d064cad9798e2e49cd662a132e19"
  end

  depends_on "rust" => :build
  depends_on :linux

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/systemctl-tui")
  end

  test do
    system bin/"systemctl-tui", "--version"
  end
end
