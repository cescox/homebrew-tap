cask "gestures" do
  version "0.5.0"
  sha256 "d247eae895f753018b77b42ce8644f875db56ca31a60ae910bcea2bd7fab8aa6"

  url "https://github.com/cescox/mac-gestures/releases/download/v#{version}/Gestures-#{version}.zip"
  name "Gestures"
  desc "Choose what your trackpad's multi-finger gestures do"
  homepage "https://github.com/cescox/mac-gestures"

  livecheck do
    url "https://github.com/cescox/mac-gestures/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Gestures.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/Gestures.app"], must_succeed: false
  end

  uninstall quit: "com.cescox.gestures"

  zap trash: [
    "~/Library/Caches/com.cescox.gestures",
    "~/Library/Containers/com.cescox.gestures",
  ]

  caveats <<~EOS
    Gestures asks for Accessibility on its first launch (Device Control and Data Access
    from macOS 27): it uses it to see your gestures and to click or press keys for you.
    The cask removed macOS's quarantine flag, so Gatekeeper does not ask before it opens.
  EOS
end
