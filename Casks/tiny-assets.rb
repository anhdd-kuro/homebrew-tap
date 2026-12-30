cask "tiny-assets" do
  on_sonoma :or_older do
    version "0.1.10"
    sha256 "cd2d9f69686b0520281a45145747be4e4dc787fe08edd59291846812e629ccf1"
  end
  on_sequoia :or_newer do
    version "0.2.1"
    sha256 "d7834899ae2527bd379b088422c5a01ff0a5f3c7cc583964105b9dd4ed7be942"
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
