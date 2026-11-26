cask "tiny-assets" do
  version "0.1.1"
  sha256 "ea5f26cb7f5edccb3d2e84c9137a7428c7f83ef32fa34bb6217c5f9f55b4247b"

  url "https://github.com/anhdd-kuro/tiny-png/releases/download/v#{version}/tiny-assets-#{version}-macos-arm64.zip"
  name "tiny assets"
  desc "Offline image compression and screenshot automation"
  homepage "https://github.com/anhdd-kuro/tiny-png"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "tiny assets.app"

  caveats <<~EOS
    tiny assets is ad-hoc signed and is not Apple-notarized.
    macOS may require approval in System Settings before first launch.
    Homebrew does not bypass Gatekeeper or grant app permissions.
  EOS
end
