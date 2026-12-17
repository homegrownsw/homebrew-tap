# Written by scripts/homebrew-cask in homegrownsw/hammock at each Mac release: change it there, not here.
cask "hammock" do
  version "2026.18.0,1987"
  sha256 "f349a592bc06f9d8b9ac9f1858c6daeaadd445c4ce1b36f3f9d4ce82bb3936af"

  url "https://github.com/homegrownsw/hammock/releases/download/Mac-v#{version.csv.first}-r#{version.csv.second}/Hammock-#{version.csv.second}.zip"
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
