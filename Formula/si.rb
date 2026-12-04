# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.1.0/si_v5.1.0_darwin_arm64"
      sha256 "e0be05184c45bbb45690665ad12191399fb77727bf4079901cb0c95ef857c2fe"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.1.0/si_v5.1.0_darwin_amd64"
      sha256 "98e4d7d9345e14e9021ba1e3c55a45466e8f4963b2f72a75477d8b2c66a5994f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.1.0/si_v5.1.0_linux_arm64"
      sha256 "d2ffea4d3af7a0f779b4c8d5c79afd37ff0a31c4848d25d506428d4b6c0217bb"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.1.0/si_v5.1.0_linux_amd64"
      sha256 "026823162ee138f0838272244700ed0db9733a473899a75dc7eaa0ab2c310dc6"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
