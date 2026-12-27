class Lmkit < Formula
  desc "Command-line tool for LiteRT-LM models and server"
  homepage "https://github.com/maoudia/litertlm-tools"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/maoudia/litertlm-tools/releases/download/v0.9.0/lmkit-aarch64-apple-darwin"
      sha256 "169c5a0e76b6aa8593d0be6d49ca971b512588223138c45fcaf13706e41a8db0"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/maoudia/litertlm-tools/releases/download/v0.9.0/lmkit-x86_64-unknown-linux-gnu"
      sha256 "be39bbeb4e95295e512e1e829b071c48ac09a2ebe4dfc220c785d53032f561e5"
    end
  end

  def install
    bin.install Dir["lmkit-*"].first => "lmkit"
  end

  test do
    system bin/"lmkit", "--help"
  end
end
