# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.10.0/si_v4.10.0_darwin_arm64"
      sha256 "86c64af0dd6b53d5a5e96f3bfa97add17cfa3666d19dd5c6d6328912a0262323"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.10.0/si_v4.10.0_darwin_amd64"
      sha256 "f2a1a346c6de59c2ac325dcec7770bbbf9f70e519bbaee98c5eed52b9327f3eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.10.0/si_v4.10.0_linux_arm64"
      sha256 "a4afc72ca6a9ac21ee6b341cead15dc01385ae1a22111500c0537e726a9db641"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.10.0/si_v4.10.0_linux_amd64"
      sha256 "24d45433b65a43a49113a5cebb6d773687511781c28cba4c1d2064b4f8864ae4"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
