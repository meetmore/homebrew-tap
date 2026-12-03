cask "appy" do
  version "2.10.0"
  sha256 "119ad5bfc1e6a4d2e231c1403147af7ac74d42a16366c55df3ebbf76d11f5a1d"

  url "https://capy.2qs.xyz/Appy-#{version}.dmg",
      verified: "capy.2qs.xyz/"
  name "Appy"
  desc "Launcher with clipboard, screenshots, voice input, web apps and an MCP server"
  homepage "https://appy.sh/"

  livecheck do
    url "https://capy.2qs.xyz/appy-appcast.xml"
    strategy :sparkle do |items|
      items.map(&:short_version)
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Appy.app"
  binary "#{appdir}/Appy.app/Contents/MacOS/Appy", target: "appy"

  uninstall quit: "th.co.ms.appy"

  zap trash: [
    "~/Applications/Appy Apps",
    "~/Library/Application Support/Appy",
    "~/Library/Caches/appy",
    "~/Library/Caches/th.co.ms.appy",
    "~/Library/HTTPStorages/appy",
    "~/Library/HTTPStorages/th.co.ms.appy",
    "~/Library/HTTPStorages/th.co.ms.appy.binarycookies",
    "~/Library/Preferences/appy.plist",
    "~/Library/Preferences/th.co.ms.appy.plist",
    "~/Library/Preferences/th.co.ms.appy.web.*.plist",
    "~/Library/WebKit/th.co.ms.appy",
    "~/Library/WebKit/th.co.ms.appy.web.*",
  ]
end
