cask "fantastic" do
  version "1.0.0"
  sha256 "9f26ed9ca6de7aa6b227c126eb20f9622acc79ced39061541d42bc98e8a019a7"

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
