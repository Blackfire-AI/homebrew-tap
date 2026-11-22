class Brigada < Formula
  desc "Coordinate coding agents with checks and cross-reviews"
  homepage "https://github.com/Blackfire-AI/brigada"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.4.0/brigada-darwin-arm64.tar.gz"
      sha256 "336251e6552296330237b80cb1728d2ba0ec6f2ad4f3e88d1518e6a7f7777707"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.4.0/brigada-darwin-amd64.tar.gz"
      sha256 "cf45f6c82f4f6a30d4a06e296fff3b16226f68e1697722ab5a7bda3a1c04d171"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.4.0/brigada-linux-arm64.tar.gz"
      sha256 "98e4aa1dfe5257cf5642fc0e8164edb934349a6d5009d0790b1991313b650b40"
    end

    on_intel do
      url "https://github.com/Blackfire-AI/brigada/releases/download/v1.4.0/brigada-linux-amd64.tar.gz"
      sha256 "f96e35a8abc65dbea6ea7814a188e744030cf59caa4681a67517129b0673463f"
    end
  end

  def install
    bin.install "brigada"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brigada version")
  end
end
