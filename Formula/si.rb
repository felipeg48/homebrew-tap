# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.13.0/si_v4.13.0_darwin_arm64"
      sha256 "16f52e5f26f5c3fcc7b69f7a9a9ab0259e2a55b587308c50c89b023249e35738"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.13.0/si_v4.13.0_darwin_amd64"
      sha256 "889da9b96123c68ce8392ee7d9f59da6f557e6b92d5d6cc188fb388c9b3aaf45"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.13.0/si_v4.13.0_linux_arm64"
      sha256 "d30c608539dee624f2a3a33ab5ce8820b843c4541ac01ba4436b31c0108a9097"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.13.0/si_v4.13.0_linux_amd64"
      sha256 "805d0991926a8f822b61650f5e5f194df7f78d3c1fa9519c8f9f90d92e769bba"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
