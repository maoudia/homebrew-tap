cask "lmkit-studio" do
  version "0.10.0"
  sha256 "bce98f0bfa19832410ae90fee6a88ad50d18d398ee708ba6169b3da98edcbc7c"

  url "https://github.com/maoudia/litertlm-tools/releases/download/v#{version}/lmkit-studio-aarch64-apple-darwin.tar.gz"
  name "LMKit Studio"
  desc "Desktop app for LiteRT-LM"
  homepage "https://github.com/maoudia/litertlm-tools"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "LMKit Studio.app"

  zap trash: "~/Library/Preferences/com.maoudia.lmkit.studio.plist"

  caveats <<~CAVEATS
    The app is not notarized. If macOS blocks it on first launch, allow it in
    System Settings > Privacy & Security.
  CAVEATS
end
