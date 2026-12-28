cask "lidkeep" do
  version "2.3.1"
  sha256 "f367d78e2af80f0ee53bdea16365d7e06990a69c4b8151ac5763a921780dded9"

  url "https://github.com/Hoodas101/lidkeep/releases/download/v#{version}/LidKeep-#{version}.dmg"
  name "LidKeep"
  desc "Turn off your Mac's built-in display without sleeping and keep running with the lid closed"
  homepage "https://github.com/Hoodas101/lidkeep"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "LidKeep.app"
  binary "lidkeep"

  uninstall launchctl: [
                "com.lidkeep.bar",
                "com.lidkeep.nosleep.reset",
              ],
            quit:      "com.lidkeep.bar",
            delete:    [
              "/etc/sudoers.d/lidkeep",
              "/Library/LaunchDaemons/com.lidkeep.nosleep.reset.plist",
              "~/Library/LaunchAgents/com.lidkeep.bar.plist",
            ]

  zap trash: [
    "~/Library/Application Support/LidKeep",
  ]

  caveats <<~EOS
    This build is signed ad-hoc rather than notarized, and Homebrew applies the
    quarantine attribute on install. Gatekeeper therefore blocks the first
    launch — on recent macOS it may move the app straight to the Trash.

    Clear the flag once, then open the app as usual:

      xattr -dr com.apple.quarantine "#{appdir}/LidKeep.app"

    Check whether the flag is present with:

      xattr -p com.apple.quarantine "#{appdir}/LidKeep.app"

    Notarized builds will remove the need for this step.
  EOS
end
