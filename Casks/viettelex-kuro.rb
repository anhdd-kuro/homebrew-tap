cask "viettelex-kuro" do
  version "2.0.4-kuro.1"
  sha256 "17e8c038ef027683d161d74329be48d3811ad18976c20bec2f021fa2db2622d9"

  url "https://github.com/anhdd-kuro/VietTelex/releases/download/v#{version}/VietTelex-#{version}-arm64.zip"
  name "VietTelex Kuro"
  desc "Vietnamese Telex input method for macOS"
  homepage "https://github.com/anhdd-kuro/VietTelex"

  conflicts_with cask: "viettelex"
  depends_on arch: :arm64
  depends_on macos: :ventura

  artifact "VietTelex.app", target: "~/Library/Input Methods/VietTelex.app"

  uninstall quit: "com.viettelex.inputmethod.telex"

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. macOS may require approval
    or refuse input source registration. Add VietTelex in Keyboard settings.
    Use Homebrew for updates. The in-app updater tracks upstream releases.
  EOS
end
