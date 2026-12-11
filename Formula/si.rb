# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.15.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.3/si_v5.15.3_darwin_arm64"
      sha256 "39e4332b9da9d81e91d18349568e307c0f6e56ae0e3d8c036348a47b0a0cd1bd"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.3/si_v5.15.3_darwin_amd64"
      sha256 "51913a846d5e9dd3ddf4d62ef45304a847be57b60c74f455da1aeffbfca9c017"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.3/si_v5.15.3_linux_arm64"
      sha256 "6d5a6cc630d3f2c7d3cd53976850c213b9884c321a02845c8a54b4300eea8415"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.3/si_v5.15.3_linux_amd64"
      sha256 "588fdff9b57b93639b56c5e6d77525554de41e30f38eab395872234420d72401"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
