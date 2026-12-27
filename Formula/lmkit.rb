class Lmkit < Formula
  desc "Command-line tool for LiteRT-LM models and server"
  homepage "https://github.com/maoudia/litertlm-tools"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/maoudia/litertlm-tools/releases/download/v0.8.0/lmkit-aarch64-apple-darwin"
      sha256 "b68ccaa090dc20986164de9fa15acaea2d572080eb5bb56550b8d3360ac9bd59"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/maoudia/litertlm-tools/releases/download/v0.8.0/lmkit-x86_64-unknown-linux-gnu"
      sha256 "e727fc640a8f012f3d3d21a425654bfab0b400eecce00adf462a5ee6c27fef9d"
    end
  end

  def install
    bin.install Dir["lmkit-*"].first => "lmkit"
  end

  test do
    system bin/"lmkit", "--help"
  end
end
