class AictlServer < Formula
  desc "OpenAI-compatible HTTP proxy for LLM providers"
  homepage "https://wittchen.io/p/aictl/"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.0/aictl-server-darwin-aarch64"
      sha256 "6304ab071232d0d0022bebd49303cc7ad2377a7f78e9147c0d6a48d0f0cd32b4"

      depends_on macos: :sonoma
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.0/aictl-server-darwin-x86_64"
      sha256 "c85df698650301ae23ee98d3c42429f1551e2947af6091669a94914a96b1c03a"
    end
  end

  # Also Windows, where Homebrew and aictl-server run inside WSL.
  on_linux do
    depends_on "patchelf" => :build
    depends_on "dbus"
    depends_on "gcc" # libstdc++

    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.0/aictl-server-linux-aarch64"
      sha256 "ff8e9c7aec85b8526610bf48f7468144b4e8357db01eff3092a4274bb43b8293"
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.0/aictl-server-linux-x86_64"
      sha256 "5b44c3c2bc22901521f71583f90c83d5be02a5767f7f00d64c56dc0ab13600b8"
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
