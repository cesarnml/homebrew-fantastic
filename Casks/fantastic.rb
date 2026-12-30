cask "fantastic" do
  version "1.2.0"
  sha256 "9c6fcf2111b333fbe3a22451aefea8694a8c0c61ff0b549f79d22063bb2aa038"

  url "https://github.com/cesarnml/fantastic/releases/download/v#{version}/Fantastic.dmg"
  name "Fantastic"
  desc "Menu bar fan control with three modes"
  homepage "https://getfantastic.vercel.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Fantastic.app"

  uninstall launchctl: "com.cesar.Fantastic.helper",
            quit:      "com.cesar.Fantastic"

  zap trash: [
    "~/Library/Caches/com.cesar.Fantastic",
    "~/Library/Preferences/com.cesar.Fantastic.plist",
  ]
end
