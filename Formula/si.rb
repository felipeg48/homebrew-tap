# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.4.0/si_v6.4.0_darwin_arm64"
      sha256 "a6c2d4ef032e784dfce4f66bd2becc84168c357a7d4eea53a173aedb4ca4c3b1"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.4.0/si_v6.4.0_darwin_amd64"
      sha256 "b37ff69a1d7c626178fe419100ef6f43fcc150c62f594cdf44cdfce2ebb7cb2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.4.0/si_v6.4.0_linux_arm64"
      sha256 "a9ba7ed2e83697264463a6667365789ab931884c151c0bedac2bd4d1867656a5"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.4.0/si_v6.4.0_linux_amd64"
      sha256 "8e86986b4a5ea9e105e7c8a9eee2e2651bef45210f69836170326b03aa6e2bf9"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
