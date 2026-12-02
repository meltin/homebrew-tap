cask "ripcord" do
  version "0.8.0"
  sha256 "85e898983e9007ea9814ff46a261d1b8aae6b6e1471584686dd5e902f99005b2"

  url "https://github.com/meltin/ripcord/releases/download/v#{version}/Ripcord.zip"
  name "Ripcord"
  desc "Small, resident launcher for Apple silicon Macs"
  homepage "https://github.com/meltin/ripcord"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Ripcord updates itself through Sparkle.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Ripcord.app"
  binary "#{appdir}/Ripcord.app/Contents/MacOS/ripcord-cli", target: "ripcord"

  zap trash: [
    "~/.config/ripcord",
    "~/Library/Application Support/Ripcord",
    "~/Library/Caches/io.github.meltin.ripcord",
    "~/Library/Preferences/io.github.meltin.ripcord.plist",
  ]
end
