# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.5.0/si_v5.5.0_darwin_arm64"
      sha256 "cab85d5a4cb62ed0d59e9353c6b164d0ee63fbafc779ff735e1137bbc1abdf2e"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.5.0/si_v5.5.0_darwin_amd64"
      sha256 "af71922773155d886fcc8cfa71d00d47e8070c6174f0aa8cdc7435284dbc880f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.5.0/si_v5.5.0_linux_arm64"
      sha256 "938de838e2696d1a3b2f6d549162eeed81ee69350ac554390edc78e4c3af87fd"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.5.0/si_v5.5.0_linux_amd64"
      sha256 "d3be2d9b043498facb9c18e3276c8933c9d57c74f7660079d6406fb2e1c39f9a"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
