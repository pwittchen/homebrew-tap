cask "horin" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.3"
  sha256 arm:   "11d0288b1f8015f325dce269b16296c70429b623b70a39dc145241d74a0d78ba",
         intel: "d5413dcf4184c52de755b86ea907d82438963488b3e39274cfa3bbceac66178c"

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
