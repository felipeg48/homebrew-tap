# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.2.0/si_v6.2.0_darwin_arm64"
      sha256 "08ad4e4d1c40a5072772a99680bc7effbd17f742f2784aa7cdea9e67869fb03e"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.2.0/si_v6.2.0_darwin_amd64"
      sha256 "ac8d194ac54de89063ee136870581b876f094bd8e74d12123f0c8173281e98fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.2.0/si_v6.2.0_linux_arm64"
      sha256 "3fa49050cffa3c2c9bbce3f1706b6c85ee4409cb4666bd6b629a6e3ddb93ee79"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.2.0/si_v6.2.0_linux_amd64"
      sha256 "8c97158f2ebb2046c32ff03047459d6459fc1411a415b43cbe2b514253fd8617"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
