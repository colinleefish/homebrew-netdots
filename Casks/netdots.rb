cask "netdots" do
  version "0.1.1"
  sha256 "078f23383be79ca5317c44fa7e07737afd3353ca9b5c01c2cb01d9ecd3714d6a"

  url "https://github.com/colinleefish/netdots/releases/download/v#{version}/NetDots-#{version}-macOS.zip"
  name "NetDots"
  desc "Nine-slot network status grid for the menu bar"
  homepage "https://github.com/colinleefish/netdots"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "NetDots.app"

  zap trash: [
    "~/Library/Application Support/NetDots",
    "~/Library/Caches/NetDots",
    "~/Library/LaunchAgents/com.colinleefish.netdots.plist",
  ]
end
