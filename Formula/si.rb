# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.6.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.4/si_v4.6.4_darwin_arm64"
      sha256 "7b011c26d8550eb24f41f5a47c13ba092b92866f8efa16f14d58192a5664b927"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.4/si_v4.6.4_darwin_amd64"
      sha256 "efdccb5ef21a9dc34e11abc9e19167f940842f6a2e81437cf5c4ef7550f671dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.4/si_v4.6.4_linux_arm64"
      sha256 "a66fe0780fae0723a3cf89418d7c5347d2b7a9d503b541e57eb3cefe8c18169a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.4/si_v4.6.4_linux_amd64"
      sha256 "00bcc9e73d70ed561e5b06d924b66af9809c3a68ba57458f468eba2bc40b13e7"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
