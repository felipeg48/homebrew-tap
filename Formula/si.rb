# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.0.0/si_v6.0.0_darwin_arm64"
      sha256 "817bf11e0a993a96f1ffbdaa67e159286ead812fda8b7166188892140ed61ab9"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.0.0/si_v6.0.0_darwin_amd64"
      sha256 "2204c198be904479c608fff155c70d962c706cb362f261382d6e57eba63d41b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.0.0/si_v6.0.0_linux_arm64"
      sha256 "81a0bbdc8cfc9882d8f16d1d7aca83636e5c6883a39164f1afaab46769008084"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.0.0/si_v6.0.0_linux_amd64"
      sha256 "a74ce946cac3aec1b18797f9615affa2b7ea3b12541fd8c67a9ee2060a02f2d1"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
