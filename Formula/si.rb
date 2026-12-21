# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.9.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.6/si_v6.9.6_darwin_arm64"
      sha256 "a3119d70d14f9d27cca38e69ef3c70b2695a879ee9c2a505bb904699469e6a59"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.6/si_v6.9.6_darwin_amd64"
      sha256 "a80f2fbefe718cb28a64327c683cd9fbf04d5551591ef6252ae271830dc6174f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.6/si_v6.9.6_linux_arm64"
      sha256 "813f27294a8a4eca98ca57f1ec748b5f69d1ec853f3ac1ccb8926ee7787ea781"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.6/si_v6.9.6_linux_amd64"
      sha256 "4a673eaafc58b81fc0478d4e58ce473a6f9dbccf92143e5e837346d18c7c9854"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
