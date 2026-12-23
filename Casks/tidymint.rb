cask "tidymint" do
  version "1.0.7"
  sha256 "b77b03cfa8ef6c8d46f89b13c988ef77da4cca99c372009380dfc4f5bd1d10a9"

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
