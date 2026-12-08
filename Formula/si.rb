# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.14.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.14.1/si_v5.14.1_darwin_arm64"
      sha256 "2c7fe9f0b3fc9faa102a18312b8a01b1aab3a64fda6699d60cb2ab7b135672ca"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.14.1/si_v5.14.1_darwin_amd64"
      sha256 "ffcbe9ea26007a8e6fe97e60af650664e05dca7502fa205fb83eddfa468d457a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.14.1/si_v5.14.1_linux_arm64"
      sha256 "b1934bc2a59bc9812d26f99a38a783aafc5377c7ac71a34a9072b35c569182dc"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.14.1/si_v5.14.1_linux_amd64"
      sha256 "679ae8e13d12aa7a71a2d13299631917d1b815fc02567009e9ff6e53801dc236"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
