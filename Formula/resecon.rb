class Resecon < Formula
  desc "SoftEther VPN client (command-line tool and daemon)"
  homepage "https://github.com/Igoatyouu/resecon"
  version "0.5.3"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # On macOS, install the app instead: brew install --cask igoatyouu/tap/resecon
  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/Igoatyouu/resecon/releases/download/v#{version}/resecon-v#{version}-linux-amd64.zip"
      sha256 "003664b4b60324760bc1072da467884849303b946d47dbaa776cf952c3257a5c"
    end
    on_arm do
      url "https://github.com/Igoatyouu/resecon/releases/download/v#{version}/resecon-v#{version}-linux-arm64.zip"
      sha256 "6c5a49497095b6a3f5f61ad49864e3808b69b88185897a68f4ca3deb13009b7c"
    end
  end

  def install
    bin.install "resecon"
  end

  def caveats
    <<~EOS
      Register the VPN daemon (needed once, and after every brew upgrade):
        sudo #{opt_bin}/resecon service install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/resecon version")
  end
end
