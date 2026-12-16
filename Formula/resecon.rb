class Resecon < Formula
  desc "SoftEther VPN client (command-line tool and daemon)"
  homepage "https://github.com/Igoatyouu/resecon"
  version "0.6.2"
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
      sha256 "b38a0dc80ec0a0f325abad02c3fcee7afabc84b228cc4efaa6e5da6d7056175d"
    end
    on_arm do
      url "https://github.com/Igoatyouu/resecon/releases/download/v#{version}/resecon-v#{version}-linux-arm64.zip"
      sha256 "76c4a46a4ff69aa92ad30dacfe7faea80c8c7a307ca765d7f97110e68560030f"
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
