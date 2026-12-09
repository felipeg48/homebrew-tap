# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.15.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.2/si_v5.15.2_darwin_arm64"
      sha256 "19eb48aa77c6faa064b0e608f942dae1873f83e11dc7bb07fa9f4d7784547c1d"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.2/si_v5.15.2_darwin_amd64"
      sha256 "9e1e4f52dfd8f0bb392e1a5a8b68ed4c9a9ac917a986c452c778e190dbb83d04"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.2/si_v5.15.2_linux_arm64"
      sha256 "610ccef382449c135323b0010a5d54fb7f35ef9b87f52509a13307f915846f39"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.2/si_v5.15.2_linux_amd64"
      sha256 "8350d27877260f5996796b67f90f05e540342304f715488784e751ad704ec82e"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
