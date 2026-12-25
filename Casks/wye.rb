cask "wye" do
  version "0.3.2"
  sha256 "0d6dc17eb0049e0923a8e9f3ad49a4bfb5bd232b3f3a0838aecbc6b9abaea3f4"

  url "https://github.com/vmaerten/wye/releases/download/v#{version}/wye_#{version}_darwin_arm64.zip"
  name "Wye"
  desc "Default browser that opens each link in the right browser and profile"
  homepage "https://wye.vmaerten.fr/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Wye.app"
  binary "#{appdir}/Wye.app/Contents/MacOS/wye"

  # Self-signed, not notarised: without this, Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Wye.app"]
  end

  # Wye stays resident: quit it before replacing it.
  uninstall quit: "fr.vmaerten.wye"

  zap trash: "~/Library/Logs/wye.log"
end
