# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.9.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.1/si_v6.9.1_darwin_arm64"
      sha256 "0579e7aa44e93a0726ecb9162a1be6562c7cf4a2a47f827541ff7e8fa9980a12"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.1/si_v6.9.1_darwin_amd64"
      sha256 "8dd0623c1fbe4f20636b8b2c5828bbd9e32d8d147477553eb74df0828c016db6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.1/si_v6.9.1_linux_arm64"
      sha256 "4a33da720a5387ac10019e4a11efa3d89dbc8a7141d69a58bba130ea6cd39ed4"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.1/si_v6.9.1_linux_amd64"
      sha256 "dcaf6cdeee46a0b3b358cbb6933e507f697537cc0f09e70b4eb10518b48dce79"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
