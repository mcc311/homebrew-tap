cask "humbarker" do
  version "0.1.2"
  sha256 "07a1c44bd8066b1376f59411c710ca38efa6aa7d3663fb6b6a27e47cfb0381d3"

  url "https://github.com/mcc311/humbarker/releases/download/v#{version}/HumBarker-#{version}.dmg"
  name "HumBarker"
  desc "Unofficial Spotify player for the menu bar"
  homepage "https://humbarker.mcc311.me/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "HumBarker.app"

  uninstall quit: "io.github.mcc311.humbarker"

  zap trash: [
    "~/Library/Application Support/io.github.mcc311.humbarker",
    "~/Library/Caches/io.github.mcc311.humbarker",
    "~/Library/HTTPStorages/io.github.mcc311.humbarker",
    "~/Library/HTTPStorages/io.github.mcc311.humbarker.binarycookies",
    "~/Library/Preferences/io.github.mcc311.humbarker.plist",
  ]
end
