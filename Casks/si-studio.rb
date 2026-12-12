# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
cask "si-studio" do
  version "5.15.6"
  sha256 "5a6605d9dcdd392edb42ec2756ee55a9e7ed0845eeb99d11313038cb78baf03b"

  url "https://github.com/felipeg48/simple-ideas/releases/download/v#{version}/si-Studio-#{version}-macos.zip"
  name "si Studio"
  desc "Editor for si decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"

  depends_on macos: ">= :ventura"

  app "si Studio.app"

  caveats <<~EOS
    si Studio is self-signed, not notarised by Apple yet. If macOS says it
    cannot be opened, run once:
      xattr -dr com.apple.quarantine "/Applications/si Studio.app"
  EOS
end
