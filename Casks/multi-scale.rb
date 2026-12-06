cask "multi-scale" do
  version "0.3.1"
  sha256 "9f198e5eab3857f48ff74034109ce951828910247131177f12621916829c2e44"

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
