class Outcall < Formula
  desc "Host-level firewall daemon for Docker agent containers"
  homepage "https://outcall.dev"
  version "0.1.37"
  license "Apache-2.0"

  # Same signed-off release archives and SHA-256 values that
  # https://outcall.dev/install.sh verifies.
  on_macos do
    on_arm do
      url "https://github.com/outcall-dev/outcall/releases/download/v0.1.37/aarch64-apple-darwin.tar.gz"
      sha256 "a9d1d93923c4be9d1222ac48f27d0a420bb335f81ce7e866e53e447b144ddf72"
    end
    on_intel do
      url "https://github.com/outcall-dev/outcall/releases/download/v0.1.37/x86_64-apple-darwin.tar.gz"
      sha256 "40052f5441fe9821aad95602b53ec8bc336edb99036a331bc1f29cbf4a75cb7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/outcall-dev/outcall/releases/download/v0.1.37/aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7170fd3cf85a9012f9b4bd131398e4498c7776ca1378910d663abe760a68ea69"
    end
    on_intel do
      url "https://github.com/outcall-dev/outcall/releases/download/v0.1.37/x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56f52191cb12478a3c13f692db10295432f57ebbf09f76499334cada92415d5d"
    end
  end

  def install
    bin.install "outcall", "outcalld", "outcall-agent"
  end

  def caveats
    <<~EOS
      On macOS, outcalld runs inside Docker Desktop's Linux VM. Unlike
      install.sh, Homebrew does not preload the daemon image; Outcall pulls
      ghcr.io/outcall-dev/outcalld on first use.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/outcall --version")
  end
end
