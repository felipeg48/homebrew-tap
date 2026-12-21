# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.9.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.7/si_v6.9.7_darwin_arm64"
      sha256 "d98f04388bf913adfca9a5546f0175c579a8a96213ddef799addd481b5cce95b"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.7/si_v6.9.7_darwin_amd64"
      sha256 "8ba7b02c8c1e986811134747487422be90b623200e66e2f10368cd5a7e2af7c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.7/si_v6.9.7_linux_arm64"
      sha256 "a7c8fe35897167397d06cdc3975b5885e2709c856bac1cf279a9f256579ff67d"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.7/si_v6.9.7_linux_amd64"
      sha256 "f2ce8847998931416046b6109843e34e50afd2e50c9316c3bd696367e42e2bc9"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
