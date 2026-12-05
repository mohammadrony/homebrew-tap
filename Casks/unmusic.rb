cask "unmusic" do
  arch arm: "arm64"

  version "1.1.0"
  sha256 "6c44f0dcd4232ae018ad28c04295e301dfc6c3210a25a8500dce12d5817f7933"

  url "https://github.com/mohammadrony/unmusic/releases/download/v#{version}/UnMusic-#{version}-macOS-#{arch}.dmg"
  name "UnMusic"
  desc "Pure human voice, free from instruments. real-time local AI vocal isolation"
  homepage "https://github.com/mohammadrony/unmusic"

  depends_on arch: :arm64
  depends_on cask: "blackhole-2ch"

  app "UnMusic.app"

  caveats <<~EOS
    On first launch, set System Settings -> Sound -> Output to "BlackHole 2ch".
    If macOS blocks the unsigned app on first launch, run:
      xattr -cr /Applications/UnMusic.app
    or allow it in System Settings -> Privacy & Security -> Open Anyway.
  EOS
end
