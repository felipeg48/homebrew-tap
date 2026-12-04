# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.0/si_v5.13.0_darwin_arm64"
      sha256 "3cdb4214a3df94eb0fcaae0f8340c957b2b0985a75e0454c1a1df1d3048b91a0"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.0/si_v5.13.0_darwin_amd64"
      sha256 "789d7a0c5a9507460f018475704ff4d3e2ed97fb81fd4f9987e5fe5ab4f0e8ef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.0/si_v5.13.0_linux_arm64"
      sha256 "2ff8b4b8458a7a44a9b97b644a3ee8f51c0ac96a29ec26931462118940383ab6"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.0/si_v5.13.0_linux_amd64"
      sha256 "5328d51c9e4bf00a9766f7e0951e95d6b3348f535ec655dc5f3562c76bfca074"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
