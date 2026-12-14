cask "tidymint" do
  version "1.0.4"
  sha256 "4f5f3a1c2db359c6f4b71bfb9de05e3d82a8d68b0f750213275243367004e86e"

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
