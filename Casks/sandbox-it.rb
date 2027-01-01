cask "sandbox-it" do
  version "0.5.4"
  sha256 "35602f7d580fd5ee3c1604ff8f4374aecd8a59c9b2ff7e86064fdb2360666095"

  url "https://github.com/bramvanoploo/sandbox-it/releases/download/v#{version}/Sandbox-It_#{version}_universal.dmg",
      verified: "github.com/bramvanoploo/sandbox-it/"
  name "Sandbox-It"
  desc "Run desktop apps and AI agents inside OS sandbox profiles"
  homepage "https://github.com/bramvanoploo/sandbox-it"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Sandbox-It.app"

  zap trash: [
    "~/Library/Application Support/sandbox-it",
    "~/Library/Caches/sandbox-it",
    "~/Library/LaunchAgents/com.sandbox-it.app.plist",
  ]
end

# Updated automatically on each release by .github/workflows/release.yml, which
# derives this cask for the tap and sets the release version + sha256. Bump
# `version` here per release to keep this template current. Releases are not
# notarized; Homebrew installs do not set com.apple.quarantine.
