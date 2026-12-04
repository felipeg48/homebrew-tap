# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.11.0/si_v5.11.0_darwin_arm64"
      sha256 "3c56839855dc6cffec1889f9b4da6bbf463b74c17346fe26d37171fbaaaa0891"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.11.0/si_v5.11.0_darwin_amd64"
      sha256 "82e0be527fe9d962a6b84846df1371e851e265f7ed8c380777f6bd792ccc2ce8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.11.0/si_v5.11.0_linux_arm64"
      sha256 "e2ab5ab9c77597584e643a5ec239df1509f842f49433f7afe1475a97e9fafa05"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.11.0/si_v5.11.0_linux_amd64"
      sha256 "8ce2dcb18ba4a365ee81363e5d014d7eafa1fc9be20d13315b2cf2435b8f33c4"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
