class Resecon < Formula
  desc "SoftEther VPN client (command-line tool and daemon)"
  homepage "https://github.com/Igoatyouu/resecon"
  version "0.5.1"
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
      sha256 "f18484ab784a25723308cfa391a05775117a0b52def2844538a23a3bf167634d"
    end
    on_arm do
      url "https://github.com/Igoatyouu/resecon/releases/download/v#{version}/resecon-v#{version}-linux-arm64.zip"
      sha256 "d4a8d4ff43155fd6c281617cc81e85f32e9a1d8c99cf2df0f2f0a5e0425fb86f"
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
