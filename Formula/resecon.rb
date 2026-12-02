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
      sha256 "572630153b02f98e494a8e413e7e782f9d0afe6e98ae1f8b2f559e045ccd962c"
    end
    on_arm do
      url "https://github.com/Igoatyouu/resecon/releases/download/v#{version}/resecon-v#{version}-linux-arm64.zip"
      sha256 "8f05c2e604ccb9c7a4cb402c1d259f17877787b0d28e1b76fc1cc571d505defa"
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
