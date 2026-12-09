cask "displaymanage" do
  version "1.0.1"
  sha256 "c85b9ee56057d966cbe1311543e4c8307dc3f5bfffc1d1604f60f48ebed80174"

  url "https://github.com/BartosK97/display-manage-mac/releases/download/v#{version}/DisplayManage-#{version}.dmg"
  name "DisplayManage"
  desc "Menu-bar app to control external monitor brightness via DDC/CI"
  homepage "https://github.com/BartosK97/display-manage-mac"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DisplayManage.app"

  uninstall quit: "io.bytebased.displaymanage"

  zap trash: "~/Library/Preferences/io.bytebased.displaymanage.plist"
end
