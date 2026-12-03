# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.9.0/si_v4.9.0_darwin_arm64"
      sha256 "c40de2635bc28b1f9f8d868556b8ca0c5871b05c4c7b22ac1545f22b89884185"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.9.0/si_v4.9.0_darwin_amd64"
      sha256 "433ca1a22f023e47689c03fac720f37509f2d2e21bf7b66131ff3b2a27bcc216"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.9.0/si_v4.9.0_linux_arm64"
      sha256 "146c491cb9fe7b10871d81e6a91f8fec2b05634b8ceb6bc0579e9d371d2b8f85"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.9.0/si_v4.9.0_linux_amd64"
      sha256 "4ce0fc17fa7b6ed01ddda3c59a92a3a276cddd23f2a167869bb3f3149ecefe75"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
