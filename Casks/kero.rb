cask "kero" do
  arch arm: "arm64", intel: "amd64"

  version "2026.11.9"
  sha256 arm:   "9c0d3aa96ee955be93463d126b669a7e034227f897d240aace3ee176fc628765",
         intel: "f5615cac793dc6f507d0f9b08c35d5d8359801ffb28af2cef6fcd8e07e4bcb17"

  url "https://github.com/tiramission/kero/releases/download/v#{version}/kero-#{version}-#{arch}.dmg"
  name "Kero"
  desc "Terminal app optimised for agents"
  homepage "https://github.com/tiramission/kero"

  auto_updates true
  depends_on macos: :monterey

  app "Kero.app"
  binary "#{appdir}/Kero.app/Contents/MacOS/Kero", target: "kero"

  uninstall launchctl: "sh.kero.kerod",
            quit:      "sh.kero"

  caveats <<~EOS
    This fork build is signed ad hoc and is not notarized. macOS may warn
    when it is opened for the first time; allow it in System Settings if
    you trust this build.
  EOS

  zap trash: [
    "~/.config/kero",
    "~/Library/Application Support/kero",
    "~/Library/Caches/kero",
    "~/Library/Caches/sh.kero",
    "~/Library/HTTPStorages/kero.binarycookies",
    "~/Library/HTTPStorages/sh.kero",
    "~/Library/HTTPStorages/sh.kero.binarycookies",
    "~/Library/Preferences/kero.plist",
    "~/Library/Preferences/sh.kero.plist",
    "~/Library/WebKit/kero",
    "~/Library/WebKit/sh.kero",
  ]
end
