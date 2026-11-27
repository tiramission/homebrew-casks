cask "kero" do
  arch arm: "arm64", intel: "amd64"

  version "2026.11.8"
  sha256 arm:   "86dd1534260d228482c11073ec0afbb23fbccc5636f7732b896d0dbd688e39fd",
         intel: "e8a2b4155ea91574f21f5ef74d7602c6e75e6b8d1b8db4e2ca6d479ba1ca327b"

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
