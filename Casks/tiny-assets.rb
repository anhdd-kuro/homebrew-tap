cask "tiny-assets" do
  on_sonoma :or_older do
    version "0.1.10"
    sha256 "cd2d9f69686b0520281a45145747be4e4dc787fe08edd59291846812e629ccf1"
  end
  on_sequoia :or_newer do
    version "0.2.3"
    sha256 "e53707ea02293d1b988fef446841a791e37b000d3c93e17258fe34b77a1388d0"
  end

  url "https://github.com/anhdd-kuro/tiny-assets/releases/download/v#{version}/tiny-assets-#{version}-macos-arm64.zip"
  name "Tiny Assets"
  desc "Offline image compression and screenshot automation"
  homepage "https://github.com/anhdd-kuro/tiny-assets"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Tiny Assets.app"

  caveats <<~EOS
    If upgrading from 0.1.x to 0.2.x, re-enter S3 credentials in Settings if you use S3.
    Tiny Assets is ad-hoc signed and is not Apple-notarized.
    macOS may require approval in System Settings before first launch.
    Homebrew does not bypass Gatekeeper or grant app permissions.
  EOS
end
