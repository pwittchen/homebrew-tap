cask "horin" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "d416b5f080b904cc6778c7b6fe70d4d95f63b8786010552f95b389bb354e8108",
         intel: "dc35d478ba4a646d8c115c8184e7641fa4fcc9eae9f2ef86537cdcf1e77fe347"

  url "https://github.com/pwittchen/horin/releases/download/v#{version}/horin-macos-#{arch}.dmg"
  name "horin"
  desc "Minimalistic calendar"
  homepage "https://github.com/pwittchen/horin"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "horin.app"
  binary "#{appdir}/horin.app/Contents/MacOS/horin"

  zap trash: [
    "~/.horin",
    "~/Library/Caches/com.github.pwittchen.horin",
    "~/Library/Caches/horin",
    "~/Library/Preferences/com.github.pwittchen.horin.plist",
    "~/Library/WebKit/com.github.pwittchen.horin",
  ]
end
