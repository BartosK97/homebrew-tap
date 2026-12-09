cask "displaymanage" do
  version "1.1.0"
  sha256 "f9f8ad893e80f05c528bd671cf509ae081e5b782a752df482b6b7e803fc2b98f"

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
