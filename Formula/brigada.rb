class Brigada < Formula
  desc "Coordinate coding agents with checks and cross-reviews"
  homepage "https://github.com/Blackfire-AI/brigada"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.11.0/brigada-darwin-arm64.tar.gz"
      sha256 "07d4f8957d324b18d17ca178b84d3feef0e387f67b9d793f8f273059e8724762"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.11.0/brigada-darwin-amd64.tar.gz"
      sha256 "e8d5e7748ae10e5d9ec45713fd3e758c39dd2122a93c82480b2590cc84ca9ac4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.11.0/brigada-linux-arm64.tar.gz"
      sha256 "710d39f1caf29bcbbcac3fbcb7a82d08a3cf4ba2b0a48cd2ed599efd656ad7c9"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.11.0/brigada-linux-amd64.tar.gz"
      sha256 "88e955cf542a6fc3e82b1560e48dfea9cfb9a0dd98201161355069ce01d361c8"
    end
  end

  def install
    bin.install "brigada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brigada version")
  end
end
