# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.0/si_v6.8.0_darwin_arm64"
      sha256 "cc188cf4b2241dd037b04e4fe63f448cb0dee5f7cdc69f09936135472ee5d1b9"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.0/si_v6.8.0_darwin_amd64"
      sha256 "540b2826b75da0ec618f35ccf72d15be05b169e4f9afaa5e3f0199ab1d6fb395"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.0/si_v6.8.0_linux_arm64"
      sha256 "3e7356af79b4d013c7b6e30621046bd34039600340d10440fb662d5a30a2a653"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.0/si_v6.8.0_linux_amd64"
      sha256 "35f301affc2ca11432cf45d3a0f9d430817997f0a9411dd49fa2b756cd1f5365"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
