# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.0.0/si_v5.0.0_darwin_arm64"
      sha256 "d6f5f7356dd00825ef439f697e9e9b8f3158665f4ff297bfc8c21615668a42a3"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.0.0/si_v5.0.0_darwin_amd64"
      sha256 "e9ea3a600467bcda490770869d8753c4031d3de3b7490fab1a36541dd245caa8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.0.0/si_v5.0.0_linux_arm64"
      sha256 "d44de9505b0d9fdd3ac35c44da881dbe655d343d148aa91415360f79589a8817"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.0.0/si_v5.0.0_linux_amd64"
      sha256 "4b25dac22e29b144906c48abefd05962053d82aa35ef3ff7afe4ba1fe0af169e"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
