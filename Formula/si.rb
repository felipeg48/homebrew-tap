# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.11.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.3/si_v4.11.3_darwin_arm64"
      sha256 "dcab2238016b0e3226b7433a381a76fef5875715b88c3b8284ba1818845a746c"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.3/si_v4.11.3_darwin_amd64"
      sha256 "d7406d30a9a7bd6b2fb049c14805b052439cd99ec8ff6618071fa411d4534c47"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.3/si_v4.11.3_linux_arm64"
      sha256 "8e4c43f43d1c4e653340768b79e23fa7670b8cc904d0c072e807a4dd5eaf70a2"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.3/si_v4.11.3_linux_amd64"
      sha256 "6ddeb64a6e8ccf623f132e0e21a6d90888e5ab6e5349338655e04b832e44e585"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
