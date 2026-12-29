cask "fantastic" do
  version "1.1.0"
  sha256 "ae49b566287e32456f155615eedeb9a956657e2ecc8f772e1ac1fba948200f71"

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
