# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.16.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.16.0/si_v5.16.0_darwin_arm64"
      sha256 "4155a0451fca3bd5e80fbf00d69526ca0de89ee9110e431bf47d0b8706fff4a6"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.16.0/si_v5.16.0_darwin_amd64"
      sha256 "d769610ce729b091c072679fcf4fe8bd31db76f4bfb1e1942181a98d02e13af6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.16.0/si_v5.16.0_linux_arm64"
      sha256 "9b41b0ec3068e4196ad2b1586533bf01e242bbdc5f6579a5cd789fac4f1c8c80"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.16.0/si_v5.16.0_linux_amd64"
      sha256 "ef500abb44593d67a89c3a7dfb13143917f6550b07a54655786e8657b0080e2c"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
