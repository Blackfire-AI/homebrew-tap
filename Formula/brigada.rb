class Brigada < Formula
  desc "Coordinate coding agents with checks and cross-reviews"
  homepage "https://github.com/Blackfire-AI/brigada"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.6.0/brigada-darwin-arm64.tar.gz"
      sha256 "2991658c5443c5efea42365eaa7132cd850b9fe9d43f421942ab1c669058e801"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.6.0/brigada-darwin-amd64.tar.gz"
      sha256 "3996b42fd5bcae0590c1008c41862122932a3b759e605f5daa07bbe9ade9da33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.6.0/brigada-linux-arm64.tar.gz"
      sha256 "ddb50b26d5cc4eeb6ba846742afd36695febd0c89f6d19715ed373e36d2ddeb2"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.6.0/brigada-linux-amd64.tar.gz"
      sha256 "2aae884f5ec477e92796a8c8d91723c580e8222f375e1a85749a0630f6b2c342"
    end
  end

  def install
    bin.install "brigada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brigada version")
  end
end
