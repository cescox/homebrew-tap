cask "gestures" do
  version "0.2"
  sha256 "eef332b98fe18bfbc50702820c468d1f6cb4496171fc89e801431839bee49531"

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
