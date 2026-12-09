# Written by scripts/homebrew-cask in homegrownsw/hammock at each Mac release: change it there, not here.
cask "hammock" do
  version "2026.15.0,1831"
  sha256 "ce35925bf00b9b0fc60bcba5a70c2bb22dd4853471bc417115b9c61f21a831b0"

  url "https://github.com/homegrownsw/hammock/releases/download/Mac-v#{version.csv.first}-r#{version.csv.second}/Hammock-#{version.csv.second}.zip",
      verified: "github.com/homegrownsw/hammock/"
  name "Hammock"
  desc "Terminals, coding agents, browsers and simulators, always on"
  homepage "https://homegrownsw.com/hammock/"

  livecheck do
    url "https://homegrownsw.com/hammock/appcast.xml"
    strategy :sparkle do |item|
      "#{item.short_version},#{item.version}"
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Hammock.app"
  binary "#{appdir}/Hammock.app/Contents/Helpers/hmk"

  zap launchctl: "com.homegrownsw.hammock.daemon",
      quit:      [
        "com.homegrownsw.hammock",
        "com.homegrownsw.hammock.menu",
      ],
      trash:     [
        "~/.config/hammock",
        "~/Library/Application Support/Hammock",
        "~/Library/Caches/com.homegrownsw.hammock",
        "~/Library/HTTPStorages/com.homegrownsw.hammock",
        "~/Library/HTTPStorages/com.homegrownsw.hammock.binarycookies",
        "~/Library/Preferences/com.homegrownsw.hammock*.plist",
        "~/Library/Sounds/Hammock *.caf",
        "~/Library/WebKit/com.homegrownsw.hammock",
      ]
end
