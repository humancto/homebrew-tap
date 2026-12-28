cask "landit" do
  version "2.4.0"
  sha256 "103b50ca816b6b7ee8630c64e200acb8e17de4318a8ee496059978be047997e0"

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
