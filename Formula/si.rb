# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "7.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.2/si_v7.1.2_darwin_arm64"
      sha256 "56e91f9553493dbb78e20ce53c2811dc99baf35236036b3ca9f30d9beceede5e"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.2/si_v7.1.2_darwin_amd64"
      sha256 "d41ad4d8358a40d8b58b303064779556c5a08509ec957bb60660f7ad9fa59ad4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.2/si_v7.1.2_linux_arm64"
      sha256 "e2efeb23239b70923349bc835b871102565c2f6de91581423d7c2d93726aa634"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.2/si_v7.1.2_linux_amd64"
      sha256 "a94abdc940893e0eeb24900a11af9bbc98402d5ed0d827694b3e4d128aa5ea11"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
