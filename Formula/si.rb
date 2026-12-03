# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.11.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.1/si_v4.11.1_darwin_arm64"
      sha256 "1ec35a8f46da6ac0acab379ee42e16033e95a30746056080b7bd6da8966623bb"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.1/si_v4.11.1_darwin_amd64"
      sha256 "8bf46beb476d06cfc2b098e1e06be27b716610420f86a2db57f84f8752426b0f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.1/si_v4.11.1_linux_arm64"
      sha256 "caa43174b478fa936f639f076582927fc1a4f78c0979b1785c0a4011423027e0"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.11.1/si_v4.11.1_linux_amd64"
      sha256 "c89bc8160313b33da4be8b3289d2766032da604a7244d4dd60cd87467674e386"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
