cask "landit" do
  version "2.3.2"
  sha256 "c024ad46f4ff51388f68567f8baa73805fac8e3e00c72cfc933fc3b772d8a858"

  url "https://humancto.com/downloads/landit/Landit-v#{version}.dmg"
  name "Landit"
  desc "Job application tracker and interview practice tool"
  homepage "https://humancto.com/landit/"

  livecheck do
    url "https://humancto.com/landit/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Landit.app"

  zap trash: [
    "~/Library/Caches/com.landit.app",
    "~/Library/Preferences/com.landit.app.plist",
    "~/Library/Saved Application State/com.landit.app.savedState",
  ]
end
