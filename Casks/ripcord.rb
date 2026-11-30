cask "ripcord" do
  version "0.3.0"
  sha256 "e03dd5d89c4a9da64909f28c8d2359a421bd18b92404b9c9f736a97b6d318651"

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
