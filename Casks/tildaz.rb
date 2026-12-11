cask "tildaz" do
  version "0.11.2"
  sha256 "190a5d131f7fce5e317ccea6ed4bad37fb315879cc8a6c6152cb243a4cea5f54"

  url "https://github.com/ensky0/tildaz/releases/download/v#{version}/tildaz-v#{version}-macos.dmg"
  name "TildaZ"
  desc "Quake-style drop-down terminal built on libghostty-vt"
  homepage "https://tildaz.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "TildaZ.app"

  # me.ensky0.tildaz is the app ID before v0.11.0 (#903).
  uninstall launchctl: ["dev.tildaz", "me.ensky0.tildaz"],
            quit:      "dev.tildaz"

  zap trash: [
    "~/.config/tildaz",
    "~/Library/Caches/tildaz",
    "~/Library/LaunchAgents/dev.tildaz.plist",
    "~/Library/LaunchAgents/me.ensky0.tildaz.plist",
    "~/Library/Logs/tildaz",
  ]

  caveats <<~EOS
    TildaZ is signed with a self-signed certificate and is not notarized.
    If macOS blocks the first launch, run:
      xattr -d com.apple.quarantine #{appdir}/TildaZ.app

    Then grant Input Monitoring and Device Control and Data Access
    (Accessibility before macOS 27) in System Settings > Privacy & Security.
  EOS
end
