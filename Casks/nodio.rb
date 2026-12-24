cask "nodio" do
  version "0.19.0"
  sha256 "c110a6e0d91c671c115625edcade0a1af91ad51e78cf6da340805b9f5a9003f3"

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
