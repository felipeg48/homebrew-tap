# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.11.0/si_v6.11.0_darwin_arm64"
      sha256 "1aae1adc25530c0f543de9c7c006b07e4e591d2727e8c5a07d7d7ba2d108e1bc"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.11.0/si_v6.11.0_darwin_amd64"
      sha256 "7aea9f0e448be459ab588c0bfe64a4aaf38b508120b2c6e2449389de17ef5987"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.11.0/si_v6.11.0_linux_arm64"
      sha256 "3ff1f18edf1d70c505c0f25e148f1a867727afa748df6489a30d93ed2d024f5c"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.11.0/si_v6.11.0_linux_amd64"
      sha256 "86726773b413f84b815ce782c720bbfa43a1c36d7a9c4981c47e6b6d0dac4a8d"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
