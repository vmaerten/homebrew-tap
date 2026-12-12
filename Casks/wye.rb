cask "wye" do
  version "0.1.0"
  sha256 "1794b6b09f3c77855b6e423256a1ea5a2a9961f03b4682974b81dd8ec8c3c627"

  url "https://github.com/vmaerten/wye/releases/download/v#{version}/wye_#{version}_darwin_arm64.zip"
  name "Wye"
  desc "Default browser that opens each link in the right browser and profile"
  homepage "https://wye.vmaerten.fr/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Wye.app"

  # Self-signed, not notarised: without this, Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Wye.app"]
  end

  # Wye stays resident: quit it before replacing it.
  uninstall quit: "fr.vmaerten.wye"

  zap trash: "~/Library/Logs/wye.log"
end
