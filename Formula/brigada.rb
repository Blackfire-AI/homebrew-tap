class Brigada < Formula
  desc "Coordinate coding agents with checks and cross-reviews"
  homepage "https://github.com/Blackfire-AI/brigada"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.10.0/brigada-darwin-arm64.tar.gz"
      sha256 "d558710b4e6d4158146071585913511545f33888794b7173eb0b3fe48da428ff"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.10.0/brigada-darwin-amd64.tar.gz"
      sha256 "fcf95dd2e4d7558bcd586fcef230c06e670b93d8eaefcb877563cd50bff79d0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.10.0/brigada-linux-arm64.tar.gz"
      sha256 "d46c41835b77f79d0e5edbf88cc432b69b302c434082822c626a8b9ef35ccba8"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.10.0/brigada-linux-amd64.tar.gz"
      sha256 "e0c2f019310614ba388ee0cbb93f9d481557c1f917a47f6c3bd8e8b25d7f2634"
    end
  end

  def install
    bin.install "brigada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brigada version")
  end
end
