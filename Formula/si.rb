# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.8.0/si_v4.8.0_darwin_arm64"
      sha256 "7be223b2609b3967599de07106f0e652975c216866b83379e4be16c8eebbab56"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.8.0/si_v4.8.0_darwin_amd64"
      sha256 "b4f57ffc4fb013d0495539c04c0a8132787a5b039223883edb4575e1fe55d331"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.8.0/si_v4.8.0_linux_arm64"
      sha256 "0d372bdad1ddf179dc487e4f2c8959d72fbc220f3d21b7e0122381df82121e41"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.8.0/si_v4.8.0_linux_amd64"
      sha256 "8c0d6c9ca3f191dd5e5f5a6aa408dd34efb33e8bd1a65b8d37ddea52a82520fe"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
