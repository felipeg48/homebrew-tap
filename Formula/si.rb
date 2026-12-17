# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.1.0/si_v6.1.0_darwin_arm64"
      sha256 "9b0d20571938b8676149cb383350464f822956505efda98ad334085bc432ce81"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.1.0/si_v6.1.0_darwin_amd64"
      sha256 "89afc6a1a7ee9e8a50ea09e46f5e01dde37ce429934fd2bdee94faf777259247"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.1.0/si_v6.1.0_linux_arm64"
      sha256 "b8dc626e90453d23fa978c616d5ec1cfada4dddf8c4a99e290cc72aa69cf3fe8"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.1.0/si_v6.1.0_linux_amd64"
      sha256 "76fcd599989c5a369a8d08a45fb22a61c3e56b8d3a729a69003f7ecfbc41b9dd"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
