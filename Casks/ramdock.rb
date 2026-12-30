cask "ramdock" do
  version "1.1.1"
  sha256 "31c572ef3d9c1ceaa50dbf003f7d0b49ac9e32364e688dfe01372944d53263bb"

  url "https://github.com/simonsruggi/RamDock/releases/download/v#{version}/RamDock.zip"
  name "RamDock"
  desc "Featherweight RAM and CPU monitor for the menu bar with a process killer"
  homepage "https://github.com/simonsruggi/RamDock"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "RamDock.app"

  uninstall quit: "com.simone.ramdock"

  zap trash: [
    "~/Library/Caches/com.simone.ramdock",
    "~/Library/HTTPStorages/com.simone.ramdock",
    "~/Library/Preferences/com.simone.ramdock.plist",
  ]
end
