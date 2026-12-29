cask "fantastic" do
  version "1.0.2"
  sha256 "2c3a7adca11239837364785d147d720f2d6feeaf3c7ea5f6e928e56bf2e77f31"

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
