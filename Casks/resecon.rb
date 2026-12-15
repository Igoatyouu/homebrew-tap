cask "resecon" do
  version "0.6.0"
  sha256 "c72101ecd9fb79caf1b0ec25bb6e873820bc647893c24830f402c97711523694"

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

  # resecon is signed ad hoc, not notarized: without this, Gatekeeper refuses to open it
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/resecon.app"],
        writable_paths: ["resecon.app"],
        writable_base:  :appdir
  end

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
