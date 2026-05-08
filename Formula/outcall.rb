class Outcall < Formula
  desc "Host-level firewall daemon for Docker agent containers"
  homepage "https://github.com/outcall-dev/outcall"
  url "https://github.com/outcall-dev/outcall.git", tag: "v0.1.0", revision: "4ec238d6a60397d4d780cf35ca92979207ec864b"
  license "Apache-2.0"
  head "https://github.com/outcall-dev/outcall.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--manifest-path=application/Cargo.toml"
    bin.install "application/target/release/outcall" => "outcall"
    bin.install "application/target/release/outcalld" => "outcalld"
  end

  test do
    system "#{bin}/outcall", "--version"
  end
end
