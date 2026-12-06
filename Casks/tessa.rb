cask "tessa" do
  version "1.0.0"
  sha256 "39b44ea2fd50a823f768341172c6e6893ed87870655e99f430cfcababe00165c"

  url "https://github.com/Anandu-tr/tessa/releases/download/v#{version}/TESSA-#{version}.zip"
  name "TESSA"
  desc "Desktop HUD and notch alerts for macOS"
  homepage "https://github.com/Anandu-tr/tessa"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "TESSA.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/TESSA.app"]
  end

  zap trash: [
    "~/Library/Application Support/TESSA",
    "~/Library/Preferences/app.tessa.TESSA.plist",
  ]
end
