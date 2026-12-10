cask "multi-scale" do
  version "0.3.2"
  sha256 "69f6e734359d0be1fdd0ae5823c6b6fd2c221463f8075e6fcf293665e9413240"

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
