cask "tiny-assets" do
  version "0.1.4"
  sha256 "0c95ab812b6a025b8da80f1b7bcd34ea0990e19c430edb9cb6eff73a7e155c4c"

  url "https://github.com/anhdd-kuro/tiny-png/releases/download/v#{version}/tiny-assets-#{version}-macos-arm64.zip"
  name "Tiny Assets"
  desc "Offline image compression and screenshot automation"
  homepage "https://github.com/anhdd-kuro/tiny-png"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Tiny Assets.app"

  caveats <<~EOS
    Tiny Assets is ad-hoc signed and is not Apple-notarized.
    macOS may require approval in System Settings before first launch.
    Homebrew does not bypass Gatekeeper or grant app permissions.
  EOS
end
