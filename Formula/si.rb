# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.15.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.1/si_v5.15.1_darwin_arm64"
      sha256 "9b3563d63576a0b69c808dbbccbe2bf97718ef9a21369b491c901c9df8b37333"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.1/si_v5.15.1_darwin_amd64"
      sha256 "f98d8069a14b531854ee69ac133a4b38adff0bdcddd5e5e1b2558cf6afa86df1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.1/si_v5.15.1_linux_arm64"
      sha256 "fff0d33ed5d0f04b69d8085ae34604fae3bbaf6f6a5c7ad81bfa148a3b4ec05b"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.1/si_v5.15.1_linux_amd64"
      sha256 "44c82f5ec7f714eeee74efcaf5a924295883b21b0942796b2eb2bab9445d85f7"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
