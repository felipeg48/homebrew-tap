# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.6.1/si_v5.6.1_darwin_arm64"
      sha256 "ffa35d3a3180f29a11f273f00fa5b0f1e6e7d65f58d6e15ec48c5f58a9d270f5"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.6.1/si_v5.6.1_darwin_amd64"
      sha256 "017a71ef24920f045f26d93f56bccbd93da1fe3377b127865b8a3ae56f953f3a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.6.1/si_v5.6.1_linux_arm64"
      sha256 "b873670cfef0e7010ce15b270876019d0e403bc4454073759f107f0654a71f39"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.6.1/si_v5.6.1_linux_amd64"
      sha256 "9c1bf254b8fd0c40e2cff2297bc331277da2e082d87cbabdd65683312b583e74"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
