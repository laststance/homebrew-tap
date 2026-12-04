cask "multi-scale" do
  version "0.2.0"
  sha256 "e16aa81b0fa50d73cf7c194fe3759acaeb6d1e2e07db9a9b4e15064206690069"

  url "https://github.com/laststance/multi-scale/releases/download/v#{version}/multi-scale-#{version}.zip"
  name "multi-scale"
  desc "Per-app zoom for applications"
  homepage "https://github.com/laststance/multi-scale"

  depends_on macos: :sonoma

  app "multi-scale.app"
  binary "#{appdir}/multi-scale.app/Contents/MacOS/multi-scale"

  zap trash: [
    "~/Library/Application Support/multi-scale",
    "~/Library/Logs/multi-scale",
  ]

  caveats <<~EOS
    Open multi-scale once, then grant Accessibility and Screen Recording when it asks.
    Before upgrades, quit the running agent first so its windows are restored:
      multi-scale quit
  EOS
end
