class Jrs < Formula
  desc "Java build system written in Rust"
  homepage "https://wittchen.io/p/jrs/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pwittchen/jrs/releases/download/v0.16.1/jrs-aarch64-apple-darwin.tar.gz"
      sha256 "0eb840dc34dd8c84762f766f4bbd25b6c402f248e39370d923ecf8781557745b"
    end
    on_intel do
      url "https://github.com/pwittchen/jrs/releases/download/v0.16.1/jrs-x86_64-apple-darwin.tar.gz"
      sha256 "0a39bb073555b07cecd5d5aed95a1cfb46205e2ef5b4bee9c1190db07fdf4ae5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pwittchen/jrs/releases/download/v0.16.1/jrs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ba3999bce4e6461be0e87dc92d926c3f9789f75dc79e4be3b1fcb05e55dab241"
    end
    on_intel do
      url "https://github.com/pwittchen/jrs/releases/download/v0.16.1/jrs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e8453ff66698e61f8dea8ef6a2cf6fcb4b45a17c294e7f72ca57b0ec1fdff20"
    end
  end

  def install
    bin.install "jrs"
    generate_completions_from_executable(bin/"jrs", "completions")
  end

  def caveats
    <<~TEXT
      jrs drives the JDK's own tools: it needs a JDK 17 or newer on PATH or
      at JAVA_HOME, such as `brew install openjdk`.
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jrs --version")
  end
end
