cask "tessa" do
  version "1.1.0"
  sha256 "9b94539a44571a0cbea97764be9ef3ddf3dcbd77c677d19f094a481162171c29"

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
