# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.9.0/si_v5.9.0_darwin_arm64"
      sha256 "9a64860df2a04d3f31def5033ea243e3436ba3de4e3ffca6fb997e110177f723"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.9.0/si_v5.9.0_darwin_amd64"
      sha256 "d5296fedd4e644453d9deb2dfff3a6e1aea6ff6f9a72d67aca49357cd8a69eef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.9.0/si_v5.9.0_linux_arm64"
      sha256 "59835bf24c91c46d369793215ae0250a98ec128cfcec34a95353d9286e54cbed"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.9.0/si_v5.9.0_linux_amd64"
      sha256 "eae7d3caa0d4f88217ab828cc96fe75591154072e82939a9134eeb92d72314aa"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
