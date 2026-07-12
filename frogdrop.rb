cask "frogdrop" do
  version "1.4.0"
  sha256 "de1482a1356bc22c7eac84aabd52723924636a02b4d1a21d7011b13f6bebad62"

  url "https://github.com/sarthak-SyntaxSamurai/FrogDrop/releases/download/v#{version}/FrogDrop.dmg"
  name "FrogDrop"
  desc "3-in-1 macOS Menu Bar: Clipboard History, Dropzone Hub & Focus Timer"
  homepage "https://github.com/sarthak-SyntaxSamurai/FrogDrop"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "FrogDrop.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/FrogDrop.app"],
                   sudo: false
  end

  uninstall quit: "com.sarthak.FrogDrop",
            delete: "#{appdir}/FrogDrop.app"

  zap trash: [
    "~/Library/Application Support/FrogDrop",
    "~/Library/Preferences/com.sarthak.FrogDrop.plist",
  ]
end
