# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.3.0/si_v5.3.0_darwin_arm64"
      sha256 "fe636318332e74ac05300baf32488b3dded4c1f40f3d71914dff197c1eafd5d8"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.3.0/si_v5.3.0_darwin_amd64"
      sha256 "0ad94dc36df69bec6b9f15cb46d3521c3cf868490e6acad928c06732a410db5b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.3.0/si_v5.3.0_linux_arm64"
      sha256 "0a79470cc98665e4b1912b77680c5cfbed1da83ded1c9e5866b4ab20076e92d9"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.3.0/si_v5.3.0_linux_amd64"
      sha256 "6b5ef5eb2930238664096f21c5296e5a625bb8371ea2eabfe94e0dbfdca3882b"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
