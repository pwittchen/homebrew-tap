cask "nodio" do
  version "0.14.0"
  sha256 "eade1cecb3ed520a03a3096ba7bbf5a2215927b65ff30ff0e29c0ff9c7544b6f"

  url "https://github.com/pwittchen/nodio/releases/download/v#{version}/nodio-macos-aarch64.dmg"
  name "nodio"
  desc "Minimalistic Markdown note app with computed tables and charts"
  homepage "https://github.com/pwittchen/nodio"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "nodio.app"
  binary "#{appdir}/nodio.app/Contents/MacOS/nodio"

  # ~/.nodio itself stays: the default workspace, with the user's notes, lives there.
  zap trash: [
    "~/.nodio/cache",
    "~/.nodio/config.toml",
    "~/.nodio/workspaces",
    "~/Library/Caches/com.github.pwittchen.nodio",
    "~/Library/Preferences/com.github.pwittchen.nodio.plist",
    "~/Library/Saved Application State/com.github.pwittchen.nodio.savedState",
    "~/Library/WebKit/com.github.pwittchen.nodio",
  ]
end
