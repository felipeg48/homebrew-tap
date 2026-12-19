# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.3.0/si_v6.3.0_darwin_arm64"
      sha256 "aff00b5d61082016bbbdc9a723c343b0a40a1cd9c4fcc44e629f22e87f83e859"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.3.0/si_v6.3.0_darwin_amd64"
      sha256 "f627b83af83df6c67e5093c00dbc82cd28419cf38fcdb87a6dea8263ce8e59e4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.3.0/si_v6.3.0_linux_arm64"
      sha256 "c67ada71736435dafcdb692fc1cc99a41c385f280679e0987680ffead0583cc4"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.3.0/si_v6.3.0_linux_amd64"
      sha256 "5f87eb02009b634444d616f4f332366def7a6233ba135fd4e855b37ee3bf0fcd"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
