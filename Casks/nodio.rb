cask "nodio" do
  version "0.15.2"
  sha256 "f44194096e1da2c7b98c6ea4670b83d5da561beb0b4108d83114f23f39fb20eb"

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
