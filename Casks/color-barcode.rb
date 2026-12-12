cask "color-barcode" do
  version "1.1.0"
  sha256 "08a4b35408c4260f62cd63e47153ddb2bfd7a3d9f250ad8efee9fcfd3136e5de"

  url "https://github.com/NongfookZ/homebrew-colorbarcode/releases/download/v#{version}/Color-Barcode-#{version}.dmg"
  name "Color Barcode"
  desc "Turn a whole film into a colour barcode and poster"
  homepage "https://github.com/NongfookZ/homebrew-colorbarcode"

  depends_on macos: :ventura

  app "Color Barcode.app"

  # The app is ad-hoc signed (no Apple Developer ID), so clear the quarantine flag
  # to avoid the "unidentified developer" prompt on first launch.
  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Color Barcode.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.nf.colorbarcode.plist",
    "~/Library/Saved Application State/com.nf.colorbarcode.savedState",
  ]
end
