cask "color-barcode" do
  version "1.2.0"
  sha256 "fb429c7bcfe94d5b1398b6c073da4aaafc387aa2644ffd5a3f2151df3d6f2f1e"

  url "https://github.com/NongfookZ/homebrew-colorbarcode/releases/download/v#{version}/Color-Barcode-#{version}.dmg"
  name "Color Barcode"
  desc "Turn a whole film into a colour barcode and poster"
  homepage "https://github.com/NongfookZ/homebrew-colorbarcode"

  depends_on macos: :ventura

  app "Color Barcode.app"

  # The app is ad-hoc signed (no Apple Developer ID), so clear the quarantine flag
  # to avoid the "unidentified developer" prompt on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Color Barcode.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Preferences/com.nf.colorbarcode.plist",
    "~/Library/Saved Application State/com.nf.colorbarcode.savedState",
  ]
end
