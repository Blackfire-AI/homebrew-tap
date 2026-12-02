class Brigada < Formula
  desc "Coordinate coding agents with checks and cross-reviews"
  homepage "https://github.com/Blackfire-AI/brigada"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.5.0/brigada-darwin-arm64.tar.gz"
      sha256 "6d5e8ee1f5356679fe51760fa668bfe224b779a0ff141d02b159e112bf45a99e"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.5.0/brigada-darwin-amd64.tar.gz"
      sha256 "c123a711871970a82d4345d905b938de25ec38423aae5d41e0570f68d0bbc277"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.5.0/brigada-linux-arm64.tar.gz"
      sha256 "8f1c8f2ce33363582d8685223237a4cb36ff71f668c438e9a8031cc4a93ca41a"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.5.0/brigada-linux-amd64.tar.gz"
      sha256 "6d43cfa191ac50270496ebcc6787d854f9b4cd2ce1b26112444160b41a475f08"
    end
  end

  def install
    bin.install "brigada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brigada version")
  end
end
