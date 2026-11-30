cask "noren" do
  # `make publish VERSION=x` in Noren's repo sets the version and checksum.
  version "0.1.3"
  sha256 "54fad3df1786ac6e27976f8c0b2eefb358d89066825ba2cb2fc36452873a0971"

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
