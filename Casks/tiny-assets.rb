cask "tiny-assets" do
  version "0.1.2"
  sha256 "dd0694f151beb98b31098afaf1a6d0df2373cc51fcdb10591343609b45dc0cfb"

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
