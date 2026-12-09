cask "gestures" do
  version "0.3"
  sha256 "e2ad7794cb29d8b6172a3389f73e280c31c6d8e07d9ad7a39bf33687608ce844"

  url "https://github.com/cescox/mac-gestures/releases/download/v#{version}/Gestures-#{version}.zip"
  name "Gestures"
  desc "Choose what your trackpad's multi-finger gestures do"
  homepage "https://github.com/cescox/mac-gestures"

  depends_on macos: :sequoia

  app "Gestures.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/Gestures.app"], must_succeed: false
  end

  uninstall quit: "com.cescox.gestures"

  zap trash: "~/Library/Containers/com.cescox.gestures"

  caveats <<~EOS
    Gestures asks for Accessibility on its first launch (Device Control and Data Access
    from macOS 27): it uses it to see your gestures and to click or press keys for you.
    The cask removed macOS's quarantine flag, so Gatekeeper does not ask before it opens.
  EOS
end
