class AictlServer < Formula
  desc "OpenAI-compatible HTTP proxy for LLM providers"
  homepage "https://wittchen.io/p/aictl/"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.1/aictl-server-darwin-aarch64"
      sha256 "92ed247ed41b7d48a309c396d2f84ca106e86c89e42a13700d17e9e8b87dbbeb"

      depends_on macos: :sonoma
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.1/aictl-server-darwin-x86_64"
      sha256 "60982c346e669870365867cf87d98d57cbf277e1a87846e8dff41da7abebe61f"
    end
  end

  # Also Windows, where Homebrew and aictl-server run inside WSL.
  on_linux do
    depends_on "patchelf" => :build
    depends_on "dbus"
    depends_on "gcc" # libstdc++

    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.1/aictl-server-linux-aarch64"
      sha256 "af866ea2651850dda7479e5fc881ca0586072420b6a52ac53583e0c0b0c1219d"
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.1/aictl-server-linux-x86_64"
      sha256 "e3fb91470639765fa6fc16b80155f7d23a7d01a03e20d907413ba999e19e31d7"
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
