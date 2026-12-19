cask "tidymint" do
  version "1.0.6"
  sha256 "588e10989c69a791048881cfa147b6b8357f2c83d050039b0863000beca49010"

  url "https://github.com/HaiTrung-Workspace/tidymint/releases/download/v#{version}/Tidymint.zip"
  name "Tidymint"
  desc "Disk cleaner, menu bar manager, window snapping, file shelf and clipboard"
  homepage "https://tidymint.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Tidymint.app"

  zap trash: [
    "~/Library/Application Support/Tidymint",
    "~/Library/Caches/com.haitrung.diskcleanup",
    "~/Library/HTTPStorages/com.haitrung.diskcleanup",
    "~/Library/Preferences/com.haitrung.diskcleanup.plist",
  ]
end
