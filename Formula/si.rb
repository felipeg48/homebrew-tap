# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.0.1/si_v6.0.1_darwin_arm64"
      sha256 "e3de18538a00bb199c796ecc8bc504c9d0b6c45faa9d0840af345b0b9ab6efc2"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.0.1/si_v6.0.1_darwin_amd64"
      sha256 "776a6a1273a1ffe897985fc329dc6f68ad94e952964bc65c1b83f5dc98a4b1d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.0.1/si_v6.0.1_linux_arm64"
      sha256 "c1841078b80c3fb59de8b50b27232bbf12e95fda52c21d38924903f60c3ce30e"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.0.1/si_v6.0.1_linux_amd64"
      sha256 "cb1bf1245d0e338f63513181190de481f8d6cd8e89bd72f02875fcec641656d3"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
