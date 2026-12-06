cask "multi-scale" do
  version "0.3.0"
  sha256 "5337a334af262027ef7a734f1b2d7ca7e270a0ee6f0e025d1e29936fc61e2ffa"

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
