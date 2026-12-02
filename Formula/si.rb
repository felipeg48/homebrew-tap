# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.7.0/si_v4.7.0_darwin_arm64"
      sha256 "4ee7eb780b545fb1f602de70c3686c7eaee5886a1511b43c9b0fee0dac3db463"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.7.0/si_v4.7.0_darwin_amd64"
      sha256 "c4bee2f6d80f77a5f5d3e1f73dcdcb142d672b16bcc30a5eb77aeb245f18a918"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.7.0/si_v4.7.0_linux_arm64"
      sha256 "6b9eb8f71950292bc7476191a5923c65bfa52d4cc41e3fcac98e92b08c39c48f"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.7.0/si_v4.7.0_linux_amd64"
      sha256 "ba7f6feded5d8385f07e215a531c08c3c600db096ee3e14efb613ecdcf262799"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
