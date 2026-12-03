cask "ripcord" do
  version "0.9.3"
  sha256 "04cbe9df0334811e72be74fd51b876bfb08438d68a46f6a055598be2723a3400"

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
