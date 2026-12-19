# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.6.0/si_v6.6.0_darwin_arm64"
      sha256 "9a0b32a69fba7b34f61680eddb3b8d97971cbb4b33c7256bb8e94fbae762bbfd"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.6.0/si_v6.6.0_darwin_amd64"
      sha256 "3ab189dea6741adbcd2cb5623dee29d4a94bc1d0c033c99340200d7a0f792d99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.6.0/si_v6.6.0_linux_arm64"
      sha256 "c7465e8e432260a7cd4391baf2e00781371d207a7ed87f6014cee4bf879cfa9a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.6.0/si_v6.6.0_linux_amd64"
      sha256 "1dd00e6cc019551c26fe975b7b3e2b3a84fb1f266f27d5cd60538f23e71c8289"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
