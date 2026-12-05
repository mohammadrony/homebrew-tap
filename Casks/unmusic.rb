cask "unmusic" do
  arch arm: "arm64"

  version "1.1.1"
  sha256 "25b06bbb592d0c76065642a031adfef0e7c0253fc328afb9a77f7aafd4379d43"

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
