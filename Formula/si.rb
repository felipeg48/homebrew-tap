# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.6.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.3/si_v4.6.3_darwin_arm64"
      sha256 "59cdffbbbe0af83a6454d3c965e2e7575fa4dda84ea2589db2e7854f629b00b5"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.3/si_v4.6.3_darwin_amd64"
      sha256 "e293d45558689344d3c9d3812f26913b25c8124057a8d80549c38d3dcf1b62fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.3/si_v4.6.3_linux_arm64"
      sha256 "202d10211291b51d596d574ad22f5a9475b0c8466667f8f559ace27f3d336031"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.3/si_v4.6.3_linux_amd64"
      sha256 "6fa126143e681e377e85f6d94e4c3e61f21d9cad90cdf9d344119bd3b4905d85"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
