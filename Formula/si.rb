# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.12.0/si_v4.12.0_darwin_arm64"
      sha256 "38260477b387cf942faaaeb7de7590cb2af89b2a66faadda918475e169b24273"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.12.0/si_v4.12.0_darwin_amd64"
      sha256 "4e2db9fe9080f964bb33c8898868eb39cd57136e7588d2cdaa0367e19b1e82f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.12.0/si_v4.12.0_linux_arm64"
      sha256 "fc5863405b9c810aab5892cc6251afd05468bc1c80b72f97c9e2e0a19ec21777"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.12.0/si_v4.12.0_linux_amd64"
      sha256 "69d008b4cccfa221efec6c791353fa92f75a4e92b247f019e7d5faf385d7549e"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
