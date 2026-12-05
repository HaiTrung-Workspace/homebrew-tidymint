cask "tidymint" do
  version "1.0.1"
  sha256 "745f73d0a0e471952e8225fdfacbd774837343847ae84806d3658107614c167d"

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
