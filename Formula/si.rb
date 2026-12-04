# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.12.0/si_v5.12.0_darwin_arm64"
      sha256 "8ef28214291d4b6a94a54474c0bde290270e93a2c052eaaf171953450713b9a3"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.12.0/si_v5.12.0_darwin_amd64"
      sha256 "914415c0cea18f4d31edd6e1257cd315c3bfcb8c68ac4aa07cdf601ebdb68583"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.12.0/si_v5.12.0_linux_arm64"
      sha256 "4041e548f1df32ab235d44b49f6f2ca285841208f2f85fc45bc9cd3261bb4775"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.12.0/si_v5.12.0_linux_amd64"
      sha256 "40f67b0e7d6db48dc1de0dfc5d2c6eed140c10620157bf2b55f30ae1146efc6d"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
