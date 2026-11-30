# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.5.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.5.2/si_v4.5.2_darwin_arm64"
      sha256 "8203e87dd2b19fc57a6c794de20f3ca45112fe0f4df72334dd4984eec26e4974"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.5.2/si_v4.5.2_darwin_amd64"
      sha256 "2e53033332bb98acbb8feb3b03648f279d14b3a891b481d79be6d8c1686d0711"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.5.2/si_v4.5.2_linux_arm64"
      sha256 "a2365ef6be041951518f654027f971c7c4384e5a1a9b78e51d05c3dd5cf7fe8c"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.5.2/si_v4.5.2_linux_amd64"
      sha256 "5aa5ef0bbb210259c483e2aa785525c25663103196299bf8669b4ec68f0a32e9"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
