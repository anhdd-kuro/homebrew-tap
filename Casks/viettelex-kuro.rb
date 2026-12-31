cask "viettelex-kuro" do
  version "2.0.4-kuro.2"
  sha256 "b696a42961b9ea3bc12281d729533b61dd949d0738d8a51e8528155e198ebc82"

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
    After each update, remove VietTelex from Privacy & Security > Accessibility
    and add it again.
  EOS
end
