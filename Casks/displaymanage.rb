cask "displaymanage" do
  version "1.0.0"
  sha256 "0e9e57bb794e399c83076e00942e27ae5831a9f3047c472e65d1e275fdab9ba9"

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
