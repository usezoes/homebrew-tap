cask "zoes" do
  version "0.1.108"
  sha256 "6fcbb59cf145738ea8ce8a75411ee54de5f1ca96af2fcceee0c8e00a7a52df64"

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
