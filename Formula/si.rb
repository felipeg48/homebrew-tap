# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.9.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.3/si_v6.9.3_darwin_arm64"
      sha256 "b39b3f3f899a19b26899bd9c4fe3168a4434dbd8faf14a598d4bc59186bd1515"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.3/si_v6.9.3_darwin_amd64"
      sha256 "a6648da7152c974b3f3c8112834790d6dc480ac7dc69cd74b197ba58fff66b9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.3/si_v6.9.3_linux_arm64"
      sha256 "84bd3ee84ef818380bdf6a42f7d60554363891c65114d59b91305186739e0606"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.3/si_v6.9.3_linux_amd64"
      sha256 "fc52c429f0f3d59ffc6760d60d440a9ee91400b51209c6a57ea9555b00820ed1"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
