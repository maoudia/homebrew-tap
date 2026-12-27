cask "lmkit-studio" do
  version "0.8.0"
  sha256 "528e24257b6a9f4e43a64ab60be8d808ec5266913ed977ca3503e88fafbfe109"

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
