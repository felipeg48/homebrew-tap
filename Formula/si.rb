# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.8.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.3/si_v6.8.3_darwin_arm64"
      sha256 "01eff1d0fb58961a90cf2cba4fc88f19b5e4e17ef044069597ef1b7ed3fdb6f2"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.3/si_v6.8.3_darwin_amd64"
      sha256 "40741e518adf261ac23a35a2d31249e6b65f41241c6704eff67373480568c1e7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.3/si_v6.8.3_linux_arm64"
      sha256 "2095a33786eace0d916d27d9496a38014d4e0b22b76b7089aba5ca78d595f2bb"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.3/si_v6.8.3_linux_amd64"
      sha256 "7c5aee098df10b587113ef41f0ae57631673a00842f01bc4f4382cd79a56a4b2"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
