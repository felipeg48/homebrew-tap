# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.9.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.2/si_v6.9.2_darwin_arm64"
      sha256 "861c1b0966834ac95380a50b8e3582be8e5f0b1b2fa64c02fc2670c3cc13a5ef"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.2/si_v6.9.2_darwin_amd64"
      sha256 "bb69cbfacd5788a520d8c927f5643fb86b1a55a3238e14e7f25bb1c06fb4b192"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.2/si_v6.9.2_linux_arm64"
      sha256 "ac0006b76e806be836b817eee86b96c741e42efd9cb302669129b2b932a6f82a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.2/si_v6.9.2_linux_amd64"
      sha256 "fc5970566ba8bdc39c010820b28e5a6cb49006cfa4183876a0cf0878857a99a8"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
