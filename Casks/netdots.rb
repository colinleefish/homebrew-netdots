cask "netdots" do
  version "0.1.0"
  sha256 "53c09b1280ba0f0dee85b8917eb3d7164e80429576177b3200e318805404eda4"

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
