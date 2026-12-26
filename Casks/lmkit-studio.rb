cask "lmkit-studio" do
  version "0.7.0"
  sha256 "ad1909520332a64f32e47b99a2f66187e47d379bb308cdfceed0ac686d625c53"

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
