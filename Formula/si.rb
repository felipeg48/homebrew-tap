# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.9.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.8/si_v6.9.8_darwin_arm64"
      sha256 "335b2c507a9d83a370eaab0435b2d7623fbcdc2b2c076c7104c9ce4d4a6e9cca"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.8/si_v6.9.8_darwin_amd64"
      sha256 "5c859c37c3a4ff3c0a40a91353c27d74b2482ed279d8bea78409758301b07d51"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.8/si_v6.9.8_linux_arm64"
      sha256 "b17ad464cc4c23b752c61ccded4ad6bb514ede945f480762eb008d122ee1004b"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.8/si_v6.9.8_linux_amd64"
      sha256 "43feedcf8da8c7c60bdc41e42ec952097eaf085c54feeb422490857568065f7a"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
