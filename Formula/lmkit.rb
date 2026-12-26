class Lmkit < Formula
  desc "Command-line tool for LiteRT-LM models and server"
  homepage "https://github.com/maoudia/litertlm-tools"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/maoudia/litertlm-tools/releases/download/v0.7.0/lmkit-aarch64-apple-darwin"
      sha256 "6b3c66279f8b38680234e67388f31685dc5d78803f9b88c13338346441ddc4d1"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/maoudia/litertlm-tools/releases/download/v0.7.0/lmkit-x86_64-unknown-linux-gnu"
      sha256 "1b636b2ae3e5c527246c892a16ec7e826998c2067aa2c5f422ffebe1ba87361b"
    end
  end

  def install
    bin.install Dir["lmkit-*"].first => "lmkit"
  end

  test do
    system bin/"lmkit", "--help"
  end
end
