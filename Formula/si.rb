# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.8.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.2/si_v6.8.2_darwin_arm64"
      sha256 "af3a14ad0dbbca449e0380740dfcb112050138a6967cca1420c75b01d99af29e"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.2/si_v6.8.2_darwin_amd64"
      sha256 "20b3aa721ea8b4905f30865fd4e3f8b9d0be099adabf32f1304c33d91cbc9d08"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.2/si_v6.8.2_linux_arm64"
      sha256 "571d9f079c0785cdfc7c496131cde6f190416358cd0e81abe332b071ea7f76d9"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.2/si_v6.8.2_linux_amd64"
      sha256 "ef239b2f0402f8f44e269106c6985d043ebcfc9523f811e2680d5c88a994adcd"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
