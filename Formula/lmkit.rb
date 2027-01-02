class Lmkit < Formula
  desc "Command-line tool for LiteRT-LM models and server"
  homepage "https://github.com/maoudia/litertlm-tools"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/maoudia/litertlm-tools/releases/download/v0.10.0/lmkit-aarch64-apple-darwin"
      sha256 "f46e8a76811b886109d7564e870aad02d685a9cf0241d00618276168cc033b66"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/maoudia/litertlm-tools/releases/download/v0.10.0/lmkit-x86_64-unknown-linux-gnu"
      sha256 "34a007f9b98bf28529211c7ffd6ef288c92e8bef3dc504632b22576e4972832e"
    end
  end

  def install
    bin.install Dir["lmkit-*"].first => "lmkit"
  end

  test do
    system bin/"lmkit", "--help"
  end
end
