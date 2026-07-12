cask "dead-process-mate" do
  version "0.1.0"
  sha256 "3a1b96b6a7b1b6182cfba61da9a6a2a3ef37381bf4e9abab5a783fd8dad1ec0c"

  url "https://github.com/BartosK97/dead-process-mate/releases/download/v#{version}/DeadProcessMate-#{version}.dmg"
  name "Dead Process Mate"
  desc "Menu-bar tool to watch and kill leftover Node/dev processes"
  homepage "https://github.com/BartosK97/dead-process-mate"

  depends_on macos: ">= :sonoma"

  app "DeadProcessMate.app"

  # This build is ad-hoc signed (not notarized yet), so strip the download
  # quarantine after install so it launches without a Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/DeadProcessMate.app"]
  end

  uninstall quit: "games.billboard.DeadProcessMate"

  zap trash: [
    "~/Library/Preferences/games.billboard.DeadProcessMate.plist",
  ]
end
