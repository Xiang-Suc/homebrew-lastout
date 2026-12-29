cask "lastout" do
  version "0.4.4"
  sha256 "feb9f963585ccae463cfa4455e9ae5d3ad19ff9924a9dcb61f6616cb90a87eb6"

  url "https://github.com/Xiang-Suc/lastout-releases/releases/download/v#{version}/Lastout-#{version}.zip"
  name "Lastout"
  desc "Copy terminal command output for LLMs"
  homepage "https://lastout.dev/"

  livecheck do
    url "https://github.com/Xiang-Suc/lastout-releases/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Lastout.app"
  binary "#{appdir}/Lastout.app/Contents/Helpers/lo"
  binary "#{appdir}/Lastout.app/Contents/Helpers/lastout-shell"

  uninstall quit: "dev.lastout.app"

  zap trash: [
    "~/.config/lastout",
    "~/Library/Application Support/lastout",
    "~/Library/Caches/dev.lastout.app",
    "~/Library/HTTPStorages/dev.lastout.app",
    "~/Library/HTTPStorages/dev.lastout.app.binarycookies",
    "~/Library/Preferences/dev.lastout.app.plist",
  ]

  caveats <<~EOS
    Open Lastout once: it starts the trial and offers Set Up, which records your terminals.
    The shortcuts, `lo search`, `lo save` and `lo mcp` need the app running.
    `lo uninstall` removes Lastout and what it made (it runs `brew uninstall --zap` for the app).
  EOS
end
