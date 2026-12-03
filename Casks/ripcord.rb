cask "ripcord" do
  version "0.9.2"
  sha256 "d3709b5258587066ec1f7fa0e8f348ec2551aaaf9efebf3c3a13f4d1857dc797"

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
