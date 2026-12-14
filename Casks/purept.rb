cask "purept" do
  version "1.4.0"
  sha256 "b58e2b2167cc14a70bf51567b3cb8026526ff33164c8c8545876678f30e1316f"

  url "https://github.com/meqiangxu/PurePT/releases/download/v#{version}/PurePT-#{version}.dmg"
  name "PurePT"
  desc "Native macOS Private Tracker client powered by transmission-daemon JSON-RPC"
  homepage "https://github.com/meqiangxu/PurePT"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64
  depends_on formula: "transmission-cli"

  app "PurePT.app"

  zap trash: [
    "~/Library/Application Support/PurePT",
    "~/Library/Caches/com.purept.app",
    "~/Library/HTTPStorages/com.purept.app",
    "~/Library/Preferences/com.purept.app.plist",
    "~/Library/Saved Application State/com.purept.app.savedState",
  ]

  caveats <<~EOS
    PurePT connects to transmission-daemon over JSON-RPC.
    To start a local daemon on this Mac, run:
      brew services start transmission-cli
  EOS
end
