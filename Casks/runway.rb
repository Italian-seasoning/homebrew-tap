cask "runway" do
  version "4.2.3"
  sha256 "e383f717ed4fb7a4cfe534f17e9e1528c1688ac08f08df8871a0f0e7c0e9428d"

  url "https://github.com/Italian-seasoning/CodexUsageMonitor/releases/download/v#{version}/Runway-#{version}-macOS.zip"
  name "Runway"
  desc "Local Codex usage monitor with menu bar readings and widgets"
  homepage "https://italian-seasoning.github.io/CodexUsageMonitor/"

  auto_updates true
  depends_on macos: :sonoma

  app "Runway.app"

  caveats <<~EOS
    Runway is a preview release and is not Apple-notarized.
    Homebrew verifies the pinned SHA-256; macOS Gatekeeper checks remain enabled.
    If macOS blocks the first launch, review it in System Settings > Privacy & Security.
  EOS
end
