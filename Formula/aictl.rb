class Aictl < Formula
  desc "AI agent for the terminal"
  homepage "https://wittchen.io/p/aictl/"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.0/aictl-darwin-aarch64.tar.gz"
      sha256 "82f3edc348c7b5e8cb7f4414e98a49c3bb408df0463b0eb60a50c6425f1cb9d7"

      depends_on macos: :sonoma
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.0/aictl-darwin-x86_64"
      sha256 "09a4c4150588ad45453df8f7fcc5e8fe23c4075849ff02655a1669a7302663ac"
    end
  end

  # Also Windows, where Homebrew and aictl run inside WSL.
  on_linux do
    depends_on "patchelf" => :build
    depends_on "dbus"
    depends_on "gcc" # libgomp, libstdc++

    on_arm do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.0/aictl-linux-aarch64"
      sha256 "75bc3509c0db6344a3008f938120f8bffde2efc8e4b112e4915b099352cc5781"
    end
    on_intel do
      url "https://github.com/pwittchen/aictl/releases/download/v0.51.0/aictl-linux-x86_64"
      sha256 "fec94c3ddcf6e95a9a08a6f31d55b58dbf1f94bc80e38a6894f2cc93cfc3474a"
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
