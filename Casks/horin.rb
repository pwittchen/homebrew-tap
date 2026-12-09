cask "horin" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "e8f8e7844f6cea796a252c8fbe982955b15b1dbda8bb9eecacbb39d0b4b31c94",
         intel: "8ba19d07b9249dc3e4d39f2cac92c2ab5fdfc375caea182dc1b57432c7b9784e"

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
