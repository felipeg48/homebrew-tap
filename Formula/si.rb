# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.13.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.1/si_v5.13.1_darwin_arm64"
      sha256 "6c70a4e7ff9918b45b2413b91de0f5c574372b5b7cebd3dff1ea25cf57345942"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.1/si_v5.13.1_darwin_amd64"
      sha256 "2cfa5204b653d0a81c8bb043f31e255310b70370c4d5372947e601f0ddef8109"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.1/si_v5.13.1_linux_arm64"
      sha256 "443c3aeba90a5d463d213b50c3dd22875b7b9674ffd6564ba9bd470a4bc31166"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.1/si_v5.13.1_linux_amd64"
      sha256 "469fe7082567f07e154c0971f8d9ae38263780806eb79e8ea6197d1dc996ba34"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
