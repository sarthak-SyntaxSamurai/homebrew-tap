cask "frogdrop" do
  version "1.1.0"
  sha256 "963bd6bf2317f0f0258ad35b5a26cd51ad8912cb8ee75e09ec30ad9a47556da3"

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
