# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.9.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.4/si_v6.9.4_darwin_arm64"
      sha256 "77ee7c0d2f07158673a995c1f3aa2e7bafc07fff5d3d746c658e069a22338cbf"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.4/si_v6.9.4_darwin_amd64"
      sha256 "d0ccbade5dd7e4fd834371a7c7d6ab4856c1d64e1f65a45c82853b11e84e9ed6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.4/si_v6.9.4_linux_arm64"
      sha256 "3c1c2396a8a553b05d394f01fdfea504befa68761faab5d06b4c7d986bbac6c9"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.4/si_v6.9.4_linux_amd64"
      sha256 "70e221c712080795a25eb3006c89e9beaab1c12256b42196baad025e5d2834b3"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
