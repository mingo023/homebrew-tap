cask "zoes" do
  version "0.1.103"
  sha256 "dfc2ecbbcff728cb1d660391e587f181bc41cf92628009b81ca4f71242e89864"

  url "https://github.com/usezoes/zoes/releases/download/v#{version}/Zoes.dmg"
  name "Zoes"
  desc "Mission control for coding agents"
  homepage "https://zoes.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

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
      /Applications/Zoes.app/Contents/Library/Helpers/AnywhereDaemon.app/Contents/MacOS/pocketd skill install
  EOS
end
