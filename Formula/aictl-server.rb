class AictlServer < Formula
  desc "OpenAI-compatible HTTP proxy for LLM providers"
  homepage "https://aictl.app"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.50.0/aictl-server-darwin-aarch64"
      sha256 "21e06b27e060b1a61071847628de6f9c94f1f04ba9f3806bd57dc9f5d43cbf66"

      depends_on macos: :sonoma
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.50.0/aictl-server-darwin-x86_64"
      sha256 "bf712c4cac4b121b697adecad7deaec43cfaefb01aaa6d8ca6088a3c626dab18"
    end
  end

  # Also Windows, where Homebrew and aictl-server run inside WSL.
  on_linux do
    depends_on "patchelf" => :build
    depends_on "dbus"
    depends_on "gcc" # libstdc++

    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.50.0/aictl-server-linux-aarch64"
      sha256 "6c4efa54aada4ee46dcb80aba1662d7279232ec9a9ebaea47d1e97f80a3dd695"
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.50.0/aictl-server-linux-x86_64"
      sha256 "7f932b3ec3e91d4877c73684b21823613a6bf495762c15fc1940fd41ec5091fe"
    end
  end

  def install
    bin.install Dir["aictl-server-*"].first => "aictl-server"
    return unless OS.linux?

    # The release binary has no rpath: point it at Homebrew's libraries.
    rpath = [formula_opt_lib("dbus"), formula_opt_lib("gcc")/"gcc/current"].join(":")
    system "patchelf", "--set-interpreter", HOMEBREW_PREFIX/"lib/ld.so", "--set-rpath", rpath, bin/"aictl-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aictl-server --version")
  end
end
