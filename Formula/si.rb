# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.5.0/si_v6.5.0_darwin_arm64"
      sha256 "6d84ab24887553985224a329fbeb3aaf836164e52e92d333c6972a6439c6b2eb"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.5.0/si_v6.5.0_darwin_amd64"
      sha256 "54a059984fadae2a43f740cbbe0b42dee97c557ab972e952d5960cdbc7d8ffb5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.5.0/si_v6.5.0_linux_arm64"
      sha256 "e288927efa9536887765343fda398046488a205550352a209d2e6ae4a2581681"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.5.0/si_v6.5.0_linux_amd64"
      sha256 "c34f5aafc8db4fde125b486125fcabb958c82fe2a4fbdcfe094350c81baeb47b"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
