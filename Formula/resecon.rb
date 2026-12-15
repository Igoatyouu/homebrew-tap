class Resecon < Formula
  desc "SoftEther VPN client (command-line tool and daemon)"
  homepage "https://github.com/Igoatyouu/resecon"
  version "0.6.0"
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
      sha256 "eb3ee1c200c8d7c82a7979c86cb9d4d246f7a0de41c3f7608463dc566fc0af0e"
    end
    on_arm do
      url "https://github.com/Igoatyouu/resecon/releases/download/v#{version}/resecon-v#{version}-linux-arm64.zip"
      sha256 "2ab88f2abdab5d44925b78ceebe2235d09f199c52af220d1fa634b2bf73f2aa0"
    end
  end

  def install
    bin.install "resecon"
  end

  def caveats
    <<~EOS
      Register the VPN daemon, once and again after every brew upgrade. Choose one:

      1. System daemon (recommended). Every program reaches the VPN with no
         setting: SSH, browsers, curl, ping... It runs as root, like the
         official SoftEther client's service.
           sudo #{opt_bin}/resecon service install

      2. User daemon, if you do not want a daemon running as root. SOCKS5 proxy
         only: nothing reaches the VPN until you configure each program by hand
         to use the proxy (SSH, Firefox, curl, git...), and ping and traceroute
         never do.
           #{opt_bin}/resecon service install --user

      See https://github.com/Igoatyouu/resecon/blob/main/docs/daemon.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/resecon version")
  end
end
