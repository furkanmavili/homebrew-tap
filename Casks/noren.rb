cask "noren" do
  # `make publish VERSION=x` in Noren's repo sets the version and checksum.
  version "0.1.1"
  sha256 "fe43b47603ac092f842f32a50523f9f78075bc1042d0ac95eba85eaa75f258e0"

  url "https://www.mavili.dev/noren/download/Noren-#{version}.dmg"
  name "Noren"
  desc "Shows music, timers, meetings, files and Claude Code in the notch"
  homepage "https://www.mavili.dev/noren"

  livecheck do
    url "https://www.mavili.dev/noren/updates/appcast.xml"
    # Skips betas, which the feed offers only to those who opt in.
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  # Noren updates itself with Sparkle.
  auto_updates true
  depends_on macos: :sonoma

  app "Noren.app"
  binary "#{appdir}/Noren.app/Contents/MacOS/notch"

  uninstall quit: "com.furkanmavili.noren"

  zap trash: [
    "~/Library/Application Support/Noren",
    "~/Library/Caches/com.furkanmavili.noren",
    "~/Library/HTTPStorages/com.furkanmavili.noren",
    "~/Library/Preferences/com.furkanmavili.noren.plist",
    "~/Library/Saved Application State/com.furkanmavili.noren.savedState",
  ]
end
