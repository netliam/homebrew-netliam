cask "scrobbleup" do
  version "2.0.1"
  sha256 "8610a0d91861d3e6bbed8d8a11b5e83b04938663f284330f2449036d42c1e113"

  url "https://github.com/netliam/scrobble.up/releases/download/v#{version}/scrobble.up.dmg"
  name "scrobble.up"
  desc "Lightweight ListenBrainz & last.fm music tracker"
  homepage "https://github.com/netliam/scrobble.up"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "scrobble.up.app"

  zap trash: [
    "~/Library/Containers/com.netliam.ScrobbleUp/",
    "~/Library/Saved Application State/com.netliam.ScrobbleUp.savedState",
  ]
end
