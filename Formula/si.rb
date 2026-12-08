# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.0/si_v5.15.0_darwin_arm64"
      sha256 "71e404399183d0666d7283651f636ecfcc429ccf5ea1419d02ec0fa3fddb6682"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.0/si_v5.15.0_darwin_amd64"
      sha256 "5df5eb55b3ad2a0a9c144645e2ec974166e1c048b0b2f414aa766bebddd2a641"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.0/si_v5.15.0_linux_arm64"
      sha256 "93306351407826c68072ebfb62a4c44da2c9ef8ebc1626ae22c2bf417fa486ab"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.0/si_v5.15.0_linux_amd64"
      sha256 "5c7a3eb0bcf6a431d7349a1c12800e031243440b4e8f808740411f8516d27bd6"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
