cask "diffdesk" do
  version "1.1.0"
  sha256 "d33d7a738a90372e48f694a305e8761f1e04240ece03ae10d14dc20701d4fb6b"

  url "https://github.com/vmaerten/diffdesk/releases/download/v#{version}/diffdesk_#{version}_darwin_arm64.zip"
  name "Diffdesk"
  desc "Review the PR you are about to open, without opening it"
  homepage "https://github.com/vmaerten/diffdesk"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Diffdesk.app"
  binary "#{appdir}/Diffdesk.app/Contents/MacOS/diffdesk"
  # The command's name before the app was renamed Diffdesk.
  binary "#{appdir}/Diffdesk.app/Contents/MacOS/diffdesk", target: "ghl"

  # Ad hoc signature, no notarisation: without this, Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Diffdesk.app"]
  end

  zap trash: [
    "~/Library/Application Support/Diffdesk",
    "~/Library/Application Support/ghl Desktop",
    "~/Library/Application Support/ghl",
    "~/Library/Caches/dev.diffdesk.desktop",
    "~/Library/Caches/dev.ghl.desktop",
    "~/Library/Preferences/dev.diffdesk.desktop.plist",
    "~/Library/Preferences/dev.ghl.desktop.plist",
    "~/Library/WebKit/dev.diffdesk.desktop",
    "~/Library/WebKit/dev.ghl.desktop",
  ]
end
