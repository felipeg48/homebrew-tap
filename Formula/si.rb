# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.7.0/si_v6.7.0_darwin_arm64"
      sha256 "d2e825cbad9377fdfd629b4c7aad22aee5eb08aacfa3bcd84f905d44a8b9eb3a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.7.0/si_v6.7.0_darwin_amd64"
      sha256 "d6380ba6c02447179fdca73256d262447f46f025b6c352c7bc9322e3754cae97"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.7.0/si_v6.7.0_linux_arm64"
      sha256 "35cc5ad4ab7f840cdcc96f88adb6799a67e8540bab6b3ec99a54bc30e151a186"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.7.0/si_v6.7.0_linux_amd64"
      sha256 "be3e3d7d0a2e12a6c04ea5b2a3e3e0d7b28aa25fbbda12a81145136740d2dbd9"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
