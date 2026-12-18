cask "zoes" do
  version "0.1.98"
  sha256 "9b26d6dcb414e87f9fb558b08a19b78a0d09cca92040bdc5144b9e590eb04d8f"

  url "https://github.com/mingo023/zoes/releases/download/v#{version}/Zoes.dmg",
      verified: "github.com/mingo023/zoes/"
  name "Zoes"
  desc "Mission control for coding agents"
  homepage "https://zoes.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Zoes.app"
  binary "#{appdir}/Zoes.app/Contents/Library/Helpers/AnywhereDaemon.app/Contents/MacOS/pocketd",
         target: "zoes"

  uninstall launchctl: "dev.mingo.anywhere.pocketd",
            quit:      "dev.mingo.anywhere"

  zap trash: [
    "~/.zoes",
    "~/Library/Caches/dev.mingo.anywhere",
    "~/Library/HTTPStorages/dev.mingo.anywhere",
    "~/Library/Preferences/dev.mingo.anywhere.plist",
    "~/Library/Saved Application State/dev.mingo.anywhere.savedState",
  ]

  caveats <<~EOS
    To teach Claude Code and Codex the zoes command, run:
      zoes skill install
  EOS
end
