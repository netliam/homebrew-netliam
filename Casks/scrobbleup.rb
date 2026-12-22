cask "scrobbleup" do
  version "2.0.0"
  sha256 "d36a735e8da9b0c4d4723e8df781275365928e259857b124de82da3da4a2606d"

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
