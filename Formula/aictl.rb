class Aictl < Formula
  desc "AI agent for the terminal"
  homepage "https://aictl.app"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.50.0/aictl-darwin-aarch64.tar.gz"
      sha256 "1c65863bba2081e8fbafb8bfe2444fa5d308339307ffe8c2994739c3fc80eab4"

      depends_on macos: :sonoma
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.50.0/aictl-darwin-x86_64"
      sha256 "9a4ac5aae693ebcccde4cb5a133fed7495e0326168502f0e13b47590f32fde0a"
    end
  end

  # Also Windows, where Homebrew and aictl run inside WSL.
  on_linux do
    depends_on "patchelf" => :build
    depends_on "dbus"
    depends_on "gcc" # libgomp, libstdc++

    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.50.0/aictl-linux-aarch64"
      sha256 "cbed9eff53962b1c2d1bef440be8bf76ea824a235cab513680f8d457f8228b6e"
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.50.0/aictl-linux-x86_64"
      sha256 "9aa5be27a2b73c3c58bad35dd95640ceef94ea92a181fcf387253e25a2ff3864"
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
