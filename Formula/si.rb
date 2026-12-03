# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.0/si_v4.11.0_darwin_arm64"
      sha256 "72e12443871d6e3675b1c4c842d97a9f1afde3d552d671bbce8fab9c3b14aece"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.0/si_v4.11.0_darwin_amd64"
      sha256 "c1178997fccd924a058ae30f4cd7703eeaae65ccb1d511241ea8ad7b4d389a10"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.0/si_v4.11.0_linux_arm64"
      sha256 "e5c466a7b872638dc0d0cfe00997d2188652ad04444ccc9662c8e793164e213a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.0/si_v4.11.0_linux_amd64"
      sha256 "903f438d68785dd53e0141c5fc458cd0c4413ea445c0e00cf845a2ea16c676a8"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
