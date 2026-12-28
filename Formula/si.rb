# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "7.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.0/si_v7.1.0_darwin_arm64"
      sha256 "9c208c37f6637801e90c2585e0581d47828fd92ad54dcc317927a2ce41051e17"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.0/si_v7.1.0_darwin_amd64"
      sha256 "5f18c53e9df30be598fa3ff6eb6089590f77aefd38ec948d70ec10164ca31fb2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.0/si_v7.1.0_linux_arm64"
      sha256 "6464120a00ad8e7159256fe682143c023bbcf8997cd21c9de4f51ebb0b3d4396"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.0/si_v7.1.0_linux_amd64"
      sha256 "a30875b1bd51242e022f1a13d875af0244e379794474d4ef0a6982734f1d12fc"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
