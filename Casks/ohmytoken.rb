cask "ohmytoken" do
  version "0.1.0-qa.2"
  sha256 "908854ecba5166bb987d8ea9a32340dbdabd9b698646e625459ef9b593f5bb6d"

  url "https://github.com/mercleodev/ohmytoken/releases/download/v0.1.0-qa.2/OhMyToken-0.1.0-arm64.dmg",
      verified: "github.com/mercleodev/ohmytoken/"
  name "OhMyToken"
  desc "Real-time AI agent token usage monitor for Claude, Codex, and Gemini"
  homepage "https://github.com/mercleodev/ohmytoken"

  app "OhMyToken.app"

  zap trash: [
    "~/Library/Application Support/OhMyToken",
    "~/Library/Preferences/com.ohmytoken.monitor.plist",
    "~/Library/Saved Application State/com.ohmytoken.monitor.savedState",
  ]

  livecheck do
    skip "QA prerelease casks are generated per release."
  end
end
