# The Homebrew cask of a stable release (filled in by eng/update-homebrew-tap.sh and pushed to codalus-dev/homebrew-tap):
# `brew install --cask codalus-dev/tap/codalus`. It installs the release's .app.zip for the Mac's architecture, which
# doesn't update itself (Velopack updates only the .pkg's install), so `brew upgrade` moves it to the next release.
cask "codalus" do
  arch arm: "arm64", intel: "x64"

  version "1.4.0"
  sha256 arm:   "8ae6559432055c0a85f189a6434f16ad18b9836c121226b3ff71d894722b260a",
         intel: "da76cf376e0489a8a1514c88aaeae049818c4200d3ea8a1364e0608c1d57068d"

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
