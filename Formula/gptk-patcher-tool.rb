cask "gptk-patcher-tool" do
  version "1.3.0"
  sha256 "071cb5b0f5eb998832fd31ae4edb4dcecc282640b312a779e01c20e297ccba83"

  url "https://github.com/macprotips/GPTK-Patcher-Tool/releases/download/v#{version}/GPTK-Patcher-Tool-#{version}.zip"
  name "GPTK Patcher Tool"
  desc "Update D3DMetal, DXMT and MoltenVK in CrossOver"
  homepage "https://github.com/macprotips/GPTK-Patcher-Tool"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "GPTK Patcher Tool.app"

  binary "#{appdir}/GPTK Patcher Tool.app/Contents/MacOS/GPTKPatcher",
         target: "gptk-patcher"

  uninstall quit: "com.macprotips.CrossOverGPTKPatcher"

  zap trash: [
    "~/Library/Application Support/GPTKPatcher",
    "~/Library/Application Support/com.macprotips.CrossOverGPTKPatcher",
    "~/Library/Caches/com.macprotips.CrossOverGPTKPatcher",
    "~/Library/HTTPStorages/com.macprotips.CrossOverGPTKPatcher",
    "~/Library/HTTPStorages/com.macprotips.CrossOverGPTKPatcher.binarycookies",
    "~/Library/Logs/GPTKPatcher",
    "~/Library/Preferences/com.macprotips.CrossOverGPTKPatcher.plist",
    "~/Library/Saved Application State/com.macprotips.CrossOverGPTKPatcher.savedState",
    "~/Library/WebKit/com.macprotips.CrossOverGPTKPatcher",
  ]
end
