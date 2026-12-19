# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.3.1/si_v6.3.1_darwin_arm64"
      sha256 "4e149e5c3192961acccb63ec58240f05f221205455ceb6703370192089de5d62"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.3.1/si_v6.3.1_darwin_amd64"
      sha256 "5480176ee74161f58be86772e7405716949efe0be3cee799d077543c1c292d96"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.3.1/si_v6.3.1_linux_arm64"
      sha256 "cb80a98098e4c95cdb3cdefb3d9fa5d3745542fa708edda887c909eeb306e51e"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.3.1/si_v6.3.1_linux_amd64"
      sha256 "200abbe6f14ce756c8f3f25a553ca640521ea20a28784f88ecb550bb01b1dcb4"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
