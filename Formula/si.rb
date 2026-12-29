# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "7.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.1/si_v7.1.1_darwin_arm64"
      sha256 "5e51d298a3dc8c30eeefa9d860f1e7db91d6bbfb5319ac87b1b8111180d2a461"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.1/si_v7.1.1_darwin_amd64"
      sha256 "185237955fef1d20523e5584b9b5f20622ef112fba3b3058b9064ed7acfd9699"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.1/si_v7.1.1_linux_arm64"
      sha256 "a12b9d577a2d0ba8242fcf5ffb21ee739dc194e6db30504e27d8d47e50e4bd29"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.1.1/si_v7.1.1_linux_amd64"
      sha256 "4fe608e0285e946cbc200ba5dca5dea80f9aab906a61a24f4cb42aa49b225fb6"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
