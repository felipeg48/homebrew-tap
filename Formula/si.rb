# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.12.0/si_v6.12.0_darwin_arm64"
      sha256 "a5cbd833e0d82d6ca461f82feda76cf87fb44e23c1337c8d1a0633947d878ea4"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.12.0/si_v6.12.0_darwin_amd64"
      sha256 "bd95a6657300cb8fdec8bff0f7967cf72c62c6b7783d19c13cba1c6ad3e5cc65"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.12.0/si_v6.12.0_linux_arm64"
      sha256 "5f0d8475ee74bf7a7d96f21af6f10ef366d27b39335dd36b3b041b2c3f947e6c"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.12.0/si_v6.12.0_linux_amd64"
      sha256 "32339eb629aaf5444234b7a88217a6858f291eadedbd77a94db8f882fd1a5b50"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
