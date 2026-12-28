cask "landit" do
  version "2.4.1"
  sha256 "3306a23de59cf80ea6d518d4c3413089f2c37e1265d9113b26c915990349cfcf"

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
