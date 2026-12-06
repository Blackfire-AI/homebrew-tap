class Brigada < Formula
  desc "Coordinate coding agents with checks and cross-reviews"
  homepage "https://github.com/Blackfire-AI/brigada"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.8.0/brigada-darwin-arm64.tar.gz"
      sha256 "3eaae48b10d08506f5db78a74b6b5f1143a0454c0f4511e6433a31bef440e0ec"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.8.0/brigada-darwin-amd64.tar.gz"
      sha256 "538b6c8e0315a6c4c38cc7fb9950fd9af2a0cdc2d52d063d1d25663a1052862b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.8.0/brigada-linux-arm64.tar.gz"
      sha256 "2267198c7e85fb21a09a683f1ce004b97a43d0505fdc910ea4924a0edcc67031"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.8.0/brigada-linux-amd64.tar.gz"
      sha256 "27b536cf449af107cad4817b91ed25873e1ba97a54ec8217831bfd8cd8df0f19"
    end
  end

  def install
    bin.install "brigada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brigada version")
  end
end
