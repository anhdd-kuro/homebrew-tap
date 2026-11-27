cask "tiny-assets" do
  version "0.1.8"
  sha256 "f54052fcf6905b0225d93068727494e55018134ac69504544ac548dc6b096801"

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
