# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.6.0/si_v5.6.0_darwin_arm64"
      sha256 "5fff61c15a2b6dcf9dc900a782b2bc0ef0412853aa37b81292e274f95fa34982"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.6.0/si_v5.6.0_darwin_amd64"
      sha256 "05865a1d744d96f50203f3bdcb127d788b55f6c1d1f576b78bf44de77c75cf01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.6.0/si_v5.6.0_linux_arm64"
      sha256 "3384b819b9083e2cb38cc1cda9c3c40db2e63a906d9e8acc8f730b5d6219b72f"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.6.0/si_v5.6.0_linux_amd64"
      sha256 "6767b6f0fdcefd6300eb155215b6c3d2a55477f6e0dc36fab516d4c93cd7e060"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
