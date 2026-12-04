# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.14.0/si_v4.14.0_darwin_arm64"
      sha256 "eeecfc7f74f3490617a2a135d60bdda0252ae13b9dd3e901d0a053fd5066f9a9"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.14.0/si_v4.14.0_darwin_amd64"
      sha256 "827adf5841d24e0a4aa5d9b96f91358a5d7d2e9fb03717ecb6d8045168f92968"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.14.0/si_v4.14.0_linux_arm64"
      sha256 "098d95ce9c66294cc66cadb69696f7c9d58176324201593134c8d9024861fe8d"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.14.0/si_v4.14.0_linux_amd64"
      sha256 "aab3e116dba66fbd621882334aa3204eb34602651ce43efffd02fbf616960ce8"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
