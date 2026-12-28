cask "wonderwhisper" do
  version "2026-12-28.2"
  sha256 "61056b3ee853cc782dcf837d819cf5f0bf0975421462286fd2d8b5dc54b5b34c"

  url "https://github.com/Smash-Dash/WonderWhisper-macOS/releases/download/#{version}/WonderWhisper-#{version}.dmg"
  name "WonderWhisper"
  desc "Voice-first productivity app: dictation, meeting notes, and live context"
  homepage "https://github.com/Smash-Dash/WonderWhisper-macOS"

  livecheck do
    url :url
    # Releases are tagged by date (2026-07-26). Homebrew's default regex only matches
    # dot-separated semver, so without this livecheck resolves to an empty version and
    # `brew audit` fails.
    regex(/^v?(\d{4}-\d{2}-\d{2}(?:\.\d+)?)$/i)
    strategy :github_latest
  end

  # The app updates itself through Sparkle, so Homebrew should not fight it.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "WonderWhisper.app"

  uninstall quit: "com.danekapoor.hermeswhisper"

  # Deliberately NOT zapping ~/Library/Application Support/HermesWhisper by default:
  # it holds the user's meeting recordings and dictation history. `brew uninstall --zap`
  # removes it explicitly.
  zap trash: [
    "~/Library/Application Support/HermesWhisper",
    "~/Library/Caches/com.danekapoor.hermeswhisper",
    "~/Library/HTTPStorages/com.danekapoor.hermeswhisper",
    "~/Library/Preferences/com.danekapoor.hermeswhisper.plist",
  ]
end
