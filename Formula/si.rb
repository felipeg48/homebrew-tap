# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.1/si_v4.6.1_darwin_arm64"
      sha256 "34eef5da83d29de928d254b89e8b0abf2bbffb3e65e057ac5adf7f68427ad33c"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.1/si_v4.6.1_darwin_amd64"
      sha256 "733e71adfbadd75af68dd611a5e1ec82a4629a6177c6ae8f7e4ef7a2c482c8f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.1/si_v4.6.1_linux_arm64"
      sha256 "cd7f948094122fc703caf8be8bcba98beeb758ac6ef683263c857faf88fffc6a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.1/si_v4.6.1_linux_amd64"
      sha256 "d7952ba4fc2fb20f67f5997f21b8a83fe997034c48dab43adf77acec8528b571"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
