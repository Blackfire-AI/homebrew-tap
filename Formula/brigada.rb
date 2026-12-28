class Brigada < Formula
  desc "Coordinate coding agents with checks and cross-reviews"
  homepage "https://github.com/Blackfire-AI/brigada"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.12.0/brigada-darwin-arm64.tar.gz"
      sha256 "d3536c8541a3cd023741410a4c70bb8329adb31edc34a1c09fb3d45f8804548c"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.12.0/brigada-darwin-amd64.tar.gz"
      sha256 "4fff77c61e6f67fe07468ceb44f437a2014873c706c50f63e09ed3b31c1ad5cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.12.0/brigada-linux-arm64.tar.gz"
      sha256 "18dd626714f43eb02b2b15f55259964bc28ec82ac57ae902dad27f052eb751ab"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.12.0/brigada-linux-amd64.tar.gz"
      sha256 "41c2075045db49b3208e65fdeb8fd7b3493a6a0c20e29d9cc52dd1b777e8601c"
    end
  end

  def install
    bin.install "brigada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brigada version")
  end
end
