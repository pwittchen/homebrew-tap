cask "horin" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "5028aa9602898925606439bcb4550f87ffd79377f0f13d1ea3c403c2fc9e4675",
         intel: "4b9cb61687030389f3e260330196b722bad518c8ebbcae924bb930766f2517ac"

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

  zap trash: [
    "~/.horin",
    "~/Library/Caches/com.github.pwittchen.horin",
    "~/Library/Caches/horin",
    "~/Library/Preferences/com.github.pwittchen.horin.plist",
    "~/Library/WebKit/com.github.pwittchen.horin",
  ]
end
