# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.0/si_v6.9.0_darwin_arm64"
      sha256 "91bf9e0800e09f437fdf15ecfdb3c379703b0cc4dd541cf6501f7f0dd4e4a4be"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.0/si_v6.9.0_darwin_amd64"
      sha256 "29a0a552a163c475105e1e104e7babf22bf865e1f84265021a0bf6713f48e6e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.0/si_v6.9.0_linux_arm64"
      sha256 "a1bb220a9bcd397bc116a2c21bae8c51655cc482426edbbf6b55b1ddde5ee176"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.0/si_v6.9.0_linux_amd64"
      sha256 "a6f86b1103b5eb2a7c2435f1594e1c501f1248af5cb88515ec110d461cf03671"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
