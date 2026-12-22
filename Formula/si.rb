# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.11.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.11.1/si_v6.11.1_darwin_arm64"
      sha256 "e003a521d205dc527a73178a7cb4c34f4879d5a0e2653ed3d13a9a170a49406c"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.11.1/si_v6.11.1_darwin_amd64"
      sha256 "5880bd474054e3e68bd8a5091421547b0939c0631c8b9f1bdec783146a656994"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.11.1/si_v6.11.1_linux_arm64"
      sha256 "2a477def23e619fa97ff697d34938637aecedff19463567c45bfcd5794ade029"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.11.1/si_v6.11.1_linux_amd64"
      sha256 "bcfea52f237778b74f023b73ac7d7b3a7a350ead88819229e96fb2041b8353e5"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
