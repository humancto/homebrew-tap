cask "landit" do
  version "2.3.4"
  sha256 "473e62d43f212a8e527bb24f918caaf40173b86ca5a1aa908ff4e7ef56ecf935"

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
