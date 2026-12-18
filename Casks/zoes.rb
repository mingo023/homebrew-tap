cask "zoes" do
  version "0.1.99"
  sha256 "80e093ecb13b7041907e21cea77780faf921c36a272ffe26628fe92459c0b123"

  url "https://github.com/mingo023/zoes/releases/download/v#{version}/Zoes.dmg"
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
