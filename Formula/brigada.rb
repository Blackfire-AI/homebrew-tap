class Brigada < Formula
  desc "Coordinate coding agents with checks and cross-reviews"
  homepage "https://github.com/Blackfire-AI/brigada"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.7.0/brigada-darwin-arm64.tar.gz"
      sha256 "6dd2feb16ae6d58369ce01a97755abaee6153fa3330baeef20918fb7b61184de"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.7.0/brigada-darwin-amd64.tar.gz"
      sha256 "43cf4bcf04a865b4c69a6e202a31c6925edf66b4c7e2a741d74b92da14982fba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.7.0/brigada-linux-arm64.tar.gz"
      sha256 "17c1fc2cf3c4cfc185e9a5a4c29a4a79a29531cba1476cb6f2e62a7ea75e1398"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.7.0/brigada-linux-amd64.tar.gz"
      sha256 "bba87082cd6fb18c2e0fcf36d481758f2026f45d8b9ffac32d2bb7568b7810e3"
    end
  end

  def install
    bin.install "brigada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brigada version")
  end
end
