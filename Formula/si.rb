# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.10.0/si_v6.10.0_darwin_arm64"
      sha256 "fcfb5f229f795584d6bbc88b2fdd2d5c7e2611395162d1ab126ef153171206f3"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.10.0/si_v6.10.0_darwin_amd64"
      sha256 "ca6d7f2e04a2631975c09644b982c9b0a3d127cb537fd58f407d5c6379f18f9a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.10.0/si_v6.10.0_linux_arm64"
      sha256 "e412be7c9c12b112e7d63728579a28dee2ababfd34b8450f7985abdf6012c43a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.10.0/si_v6.10.0_linux_amd64"
      sha256 "ffa48a82289c19a8e15132080dd0d673cf382111bcc2c0c6a378f6ab0e16b2b3"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
