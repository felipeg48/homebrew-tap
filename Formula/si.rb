# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.15.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.4/si_v5.15.4_darwin_arm64"
      sha256 "b6eb858fb32b51b3509b140f971a216374250d9352fac93fdb2856caabb7090a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.4/si_v5.15.4_darwin_amd64"
      sha256 "0f60d2375561f4566a0c6cbf6a7ce5597664ab6f8e155783f80358c1dffb814e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.4/si_v5.15.4_linux_arm64"
      sha256 "423e6ddfcf96e932d745ecaf88a83bce5bf7dd2e95e41609eaea33f2e207cece"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.4/si_v5.15.4_linux_amd64"
      sha256 "05109a47a4f2788499afe26510d3cd95f57ff37393bda6978cdf74cbe93ecefa"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
