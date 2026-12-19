# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.4.1/si_v6.4.1_darwin_arm64"
      sha256 "69ba0b685f821ff939ecc414c0ce5121b39b056aa4001f1c25a92dd88a975e90"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.4.1/si_v6.4.1_darwin_amd64"
      sha256 "8590f4a83df6873d751eacb77f5fa0e5c15fe75728f71cf3966cbcad6089f0e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.4.1/si_v6.4.1_linux_arm64"
      sha256 "07eddf82d30b98bdd3b3e3362145ee49ed08feeee6593d8aeba29701f58566a5"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.4.1/si_v6.4.1_linux_amd64"
      sha256 "850368e567ad735c249cacc604fb97fe68aa48db595ab87fc897a532e3abcb64"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
