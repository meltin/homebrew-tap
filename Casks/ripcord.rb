cask "ripcord" do
  version "0.9.9"
  sha256 "72b85ddacee092efc893e6329b7e3243cb1e26e05a45d6ce8646b003bfca5f60"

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
