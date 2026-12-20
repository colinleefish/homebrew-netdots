cask "netdots" do
  version "0.1.2"
  sha256 "c27fa8633750e6d5710234d1611041e937626f8bd3ba6e4ddc96dd4cfba64285"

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
