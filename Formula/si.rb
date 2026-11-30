# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.2/si_v4.6.2_darwin_arm64"
      sha256 "bd4888d2d558539f412fd0220199eed19ca9336df945168a2f5c7c2092828ca2"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.2/si_v4.6.2_darwin_amd64"
      sha256 "ff4277476188deae84d6f55757ab82b267da089ff13f96a12610d1a3a29388df"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.2/si_v4.6.2_linux_arm64"
      sha256 "620cd57e7719c87eb9af8ca3cad2ea072f996e5591c6155e3563bb254715900f"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.2/si_v4.6.2_linux_amd64"
      sha256 "0fa614dc019958ebcd1dca5dc47b78a55bc5b66437e071abfabcfaf45617a62c"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
