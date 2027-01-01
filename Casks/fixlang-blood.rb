cask "fixlang-blood" do
  version "0.39.0"
  sha256 "4cfe8ddf8743ef977bd4c786e88700cee4ffaf69280507f7093f456bf8d1073b"

  url "https://github.com/anhdd-kuro/fix-lang/releases/download/blood-v#{version}/FixLang-Blood-#{version}-arm64.dmg"
  name "FixLang Blood"
  desc "Native AI writing assistant for selected text"
  homepage "https://github.com/anhdd-kuro/fix-lang"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "FixLang Blood.app"

  caveats do
    unsigned_accessibility
  end
end
