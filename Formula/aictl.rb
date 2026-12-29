class Aictl < Formula
  desc "AI agent for the terminal"
  homepage "https://wittchen.io/p/aictl/"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.1/aictl-darwin-aarch64.tar.gz"
      sha256 "b42bd30611bd03afdd0b201b34b5a770d4957a2e7470064b7b574eb0a02e9f39"

      depends_on macos: :sonoma
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.1/aictl-darwin-x86_64"
      sha256 "0bb7cc7ffd1ad9ea88ac0b89cc63b01fb967c94a34b2c16c79d66180321772d5"
    end
  end

  # Also Windows, where Homebrew and aictl run inside WSL.
  on_linux do
    depends_on "patchelf" => :build
    depends_on "dbus"
    depends_on "gcc" # libgomp, libstdc++

    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.1/aictl-linux-aarch64"
      sha256 "9146511484583bbe169c11786ff23c1442ed2460e9e9576f8811e6b2b370f3cb"
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.1/aictl-linux-x86_64"
      sha256 "f56261c011509dbaad76c2718d2cd63649a8f47f47e839151e85fca3fc93514a"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      # MLX looks for mlx.metallib in the directory of the binary it runs from.
      libexec.install "aictl", "mlx.metallib"
      bin.write_exec_script libexec/"aictl"
    else
      bin.install Dir["aictl-*"].first => "aictl"
    end

    return unless OS.linux?

    # The release binary has no rpath: point it at Homebrew's libraries.
    rpath = [formula_opt_lib("dbus"), formula_opt_lib("gcc")/"gcc/current"].join(":")
    system "patchelf", "--set-interpreter", HOMEBREW_PREFIX/"lib/ld.so", "--set-rpath", rpath, bin/"aictl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aictl --version")
  end
end
