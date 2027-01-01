cask "zoes" do
  version "0.1.111"
  sha256 "58c3af0eb7d331006061907d3507346bdf7495ea632cf618b563d0df4d0a0f2f"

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
