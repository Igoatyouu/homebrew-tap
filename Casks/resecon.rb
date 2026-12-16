cask "resecon" do
  version "0.6.2"
  sha256 "cc20923d15e27b3a420155d836c4336c5e2a57816be942f14281c16051d0b558"

  url "https://github.com/Igoatyouu/resecon/releases/download/v#{version}/resecon-v#{version}-macos-arm64.zip"
  name "resecon"
  desc "SoftEther VPN client with a menu bar app"
  homepage "https://github.com/Igoatyouu/resecon"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app installs its own updates (with the administrator password, to update the daemon too)
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "resecon.app"
  binary "#{appdir}/resecon.app/Contents/MacOS/resecon"

  uninstall launchctl: "io.github.igoatyouu.resecon",
            quit:      "io.github.igoatyouu.resecon",
            delete:    [
              "/Library/LaunchDaemons/io.github.igoatyouu.resecon.plist",
              "/Library/PrivilegedHelperTools/io.github.igoatyouu.resecon",
            ]

  zap trash: [
    "/etc/resecon",
    "~/Library/Caches/resecon",
    "~/Library/LaunchAgents/io.github.igoatyouu.resecon-gui.plist",
    "~/Library/Preferences/fyne/io.github.igoatyouu.resecon",
  ]

  caveats <<~EOS
    This ad hoc build is not notarized. Keep Gatekeeper enabled and use an IT-approved distribution.

    Register the VPN daemon, once and again after updating with brew. Choose one:

    1. System daemon (recommended). Every program reaches the VPN with no setting:
       SSH, browsers, curl, ping... It runs as root, like the official SoftEther
       client's service.
         sudo #{HOMEBREW_PREFIX}/bin/resecon service install

    2. User daemon, if you do not want a daemon running as root. SOCKS5 proxy
       only: nothing reaches the VPN until you configure each program by hand
       to use the proxy (SSH, Firefox, curl, git...), and ping and traceroute
       never do.
         #{HOMEBREW_PREFIX}/bin/resecon service install --user

    See https://github.com/Igoatyouu/resecon/blob/main/docs/daemon.md

    Then open resecon from Launchpad. It installs its own updates.
  EOS
end
