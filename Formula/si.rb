# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.11.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.2/si_v4.11.2_darwin_arm64"
      sha256 "dc1bcf1daa528c94f26093e8d80217084bdf97d1ddf18b504cfa46f7615b641c"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.2/si_v4.11.2_darwin_amd64"
      sha256 "41ed328055d3320cfe2ef8f39410fc62a5f2cdbf4f681c62aa63c7071781976a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.2/si_v4.11.2_linux_arm64"
      sha256 "a83d0798682555d0f564b2f6dad5ce47247c29e74c0b64b7394a50f2730ce433"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.2/si_v4.11.2_linux_amd64"
      sha256 "3758b6536883b4f87268a02ad7c38d80eb696eefce5c43c45c1f04ea5893a0f3"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
