cask "tessa" do
  version "1.0.1"
  sha256 "2bc4869238dc09445d76388dd64f054a6e33263d5e77be22759af214018d901e"

  url "https://github.com/Anandu-tr/tessa/releases/download/v#{version}/TESSA-#{version}.zip"
  name "TESSA"
  desc "Desktop HUD and notch alerts for macOS"
  homepage "https://github.com/Anandu-tr/tessa"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "TESSA.app"

  zap trash: [
    "~/Library/Application Support/TESSA",
    "~/Library/Preferences/app.tessa.TESSA.plist",
  ]
end
