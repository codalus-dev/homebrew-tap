# The Homebrew cask of a stable release (filled in by eng/update-homebrew-tap.sh and pushed to codalus-dev/homebrew-tap):
# `brew install --cask codalus-dev/tap/codalus`. It installs the release's .app.zip for the Mac's architecture, which
# doesn't update itself (Velopack updates only the .pkg's install), so `brew upgrade` moves it to the next release.
cask "codalus" do
  arch arm: "arm64", intel: "x64"

  version "1.6.0"
  sha256 arm:   "334be2a2280e5a612ab825015c48746b8ced5003094e7ad1d27bf1391fc88d19",
         intel: "1809d5ce30b881deac0dfa2fe055e2adda2cd6f4e6a0be155976ce2c49996ced"

  url "https://github.com/codalus-dev/codalus-ide/releases/download/v#{version}/codalus-#{version}-osx-#{arch}.app.zip",
      verified: "github.com/codalus-dev/codalus-ide/"
  name "Codalus IDE"
  desc "Cross-platform, open-source IDE for .NET"
  homepage "https://codalus.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "codalus@nightly"
  depends_on macos: ">= :sequoia"

  app "Codalus IDE.app"
  binary "#{appdir}/Codalus IDE.app/Contents/MacOS/codalus"

  zap trash: [
    "~/Library/Application Support/Codalus",
    "~/Library/Caches/Codalus",
    "~/Library/Caches/velopack/Codalus",
    "~/Library/Logs/Codalus",
    "~/Library/Preferences/io.github.stavroskasidis.codalus.plist",
    "~/Library/Saved Application State/io.github.stavroskasidis.codalus.savedState",
  ]
end
