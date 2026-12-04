cask "flow-terminal" do
  version "0.1.51"
  sha256 "e06d75508b6f473ebf1766bf9895530c0b1476525297270eeec11d20527a229a"

  url "https://github.com/arcanii/Flow-releases/releases/download/v#{version}-macos/Flow-#{version}-macos.dmg"
  name "Flow"
  desc "Terminal emulator with a liquid-glass look and a built-in AI assistant"
  homepage "https://github.com/arcanii/Flow-Terminal"

  livecheck do
    url "https://raw.githubusercontent.com/arcanii/Flow-releases/main/appcast-macos.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Flow.app"

  zap trash: [
    "~/Library/Application Support/flow-terminal",
    "~/Library/Caches/com.arcanii.Flow",
    "~/Library/Caches/flow-terminal",
    "~/Library/HTTPStorages/com.arcanii.Flow",
    "~/Library/HTTPStorages/com.arcanii.Flow.binarycookies",
    "~/Library/LaunchAgents/com.arcanii.Flow.resume.plist",
    "~/Library/Preferences/com.arcanii.Flow.plist",
    "~/Library/WebKit/com.arcanii.Flow",
  ]
end
