# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.5.1/si_v5.5.1_darwin_arm64"
      sha256 "fe862430d471fcc2b1fa544aef0268e2b73b8e3041254e6bb8a65c68e20b6a1c"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.5.1/si_v5.5.1_darwin_amd64"
      sha256 "9593180fcaa5e2ee168e1130132465098195b032d59ee304ac9c7be464221a04"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.5.1/si_v5.5.1_linux_arm64"
      sha256 "a2e2d5b5100586955e5e9c23277cb0d2f46d34cab7bdd6fec02d5bb23f4d8016"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.5.1/si_v5.5.1_linux_amd64"
      sha256 "b3ddf9871b3552e7281629738d7381573bc4ceaf30657e7463385d6d58e0ff2e"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
