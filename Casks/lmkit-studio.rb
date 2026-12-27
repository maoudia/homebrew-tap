cask "lmkit-studio" do
  version "0.9.0"
  sha256 "1e51c5706240e8a67f53a66ec37926ee9f0daea11d5665e0281298dc565dcdd3"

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
