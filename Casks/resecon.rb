cask "resecon" do
  version "0.5.0"
  sha256 "aed3d2fbae59e8b63dc140b7095ce58590dd4062c78def888b4b9e8f243fd021"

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
    Register the VPN daemon (needed once, and after updating with brew):
      sudo #{HOMEBREW_PREFIX}/bin/resecon service install

    Then open resecon from Launchpad. It installs its own updates.
  EOS
end
