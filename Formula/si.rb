# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.15.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.6/si_v5.15.6_darwin_arm64"
      sha256 "9b9532e3c9b65104108cb0893985c41c359619722ce310ecc4eb4728f4132e0e"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.6/si_v5.15.6_darwin_amd64"
      sha256 "b72884115808ac45442964b0d4aa1ccd4a8629a1fb3bc29533974efb84d8dcc8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.6/si_v5.15.6_linux_arm64"
      sha256 "a21506cbfced6023cd0980b6468fecb1d77bf3f335416c2cc91885f52a811653"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.6/si_v5.15.6_linux_amd64"
      sha256 "80aed4d2584d8e175131a62f81ced7efb481cf4337f1207e82326da81c769cf7"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
