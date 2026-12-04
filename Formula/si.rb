# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.7.0/si_v5.7.0_darwin_arm64"
      sha256 "0018bc5bd1a96831b40f78c219d9e1d9d848644bc8f704b97f79328fd1d99838"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.7.0/si_v5.7.0_darwin_amd64"
      sha256 "db77533b73937dec64c95add728341a60025848a812945f54377ee4be509f118"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.7.0/si_v5.7.0_linux_arm64"
      sha256 "bd0ad099c78c897f0c6d728fbe6ab601cadbb5ae6ee6508b258c15fda96dc31a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.7.0/si_v5.7.0_linux_amd64"
      sha256 "f03b812ce2766d9b835f4f92e68cc0441d697da7ff7f311076557d1dc5adf6d0"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
