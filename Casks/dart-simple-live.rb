cask "dart-simple-live" do
  version "1.13.4"
  sha256 "dbe62debe3ee1025196ebef46085561e13ba9271b0d90a8754566929cd01f32e"
  version_with_zeros = version.split('.').map.with_index { |s, i| i > 0 && s.length == 1 ? "0#{s}" : s }.join
  url "https://github.com/June6699/dart_simple_live/releases/download/v#{version}/simple_live_app-#{version}+#{version_with_zeros}-macos.dmg"
  name "simple_live"
  desc "简简单单的看直播"
  homepage "https://github.com/June6699/dart_simple_live"

  depends_on :macos
  
  app "Simple Live.app"

  zap trash: [
    "~/Library/Containers/com.xycz.simpleLiveApp",
    "~/Library/Application Scripts/com.xycz.simpleLiveApp",
  ]
end
