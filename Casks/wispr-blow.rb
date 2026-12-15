cask "wispr-blow" do
  version "0.1.1"
  sha256 "c989be271423d9cc9d5ec3d488a2b24a198b213d54f4203b8488635aaca2c547"

  url "https://github.com/vinayskanse/homebrew-tap/releases/download/wispr-blow-v#{version}/WisprBlow.dmg"
  name "Wispr Blow"
  desc "Dictation that types what you say, with models that run on your Mac"
  homepage "https://wisprblow.web.app"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Wispr Blow.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Wispr Blow.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.wisprblow.app",
    "~/Library/Caches/com.wisprblow.app",
    "~/Library/Preferences/com.wisprblow.app.plist",
    "~/Library/WebKit/com.wisprblow.app",
  ]

  caveats <<~EOS
    Wispr Blow is not notarised by Apple. This cask removes the quarantine
    flag from Wispr Blow.app, so macOS does not run its Gatekeeper check on it.
    No other app is affected.
  EOS
end
