class Brigada < Formula
  desc "Coordinate coding agents with checks and cross-reviews"
  homepage "https://github.com/Blackfire-AI/brigada"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.9.0/brigada-darwin-arm64.tar.gz"
      sha256 "499eff3e4b388bd927c91bb9a96c59c192767a73de1199fc2dd5f59311eb5a8e"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.9.0/brigada-darwin-amd64.tar.gz"
      sha256 "c327c2cb2490bc720bd554055872e0b5a84c25753e9b27e70855711be2cc40fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.9.0/brigada-linux-arm64.tar.gz"
      sha256 "baa28ce635b0b44fb474868f612ffc513539487e721b2f0036faecb60189cb64"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.9.0/brigada-linux-amd64.tar.gz"
      sha256 "2132d4213958c5de18444ab7442591d186530505875573e230181ed0ad9d7344"
    end
  end

  def install
    bin.install "brigada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brigada version")
  end
end
