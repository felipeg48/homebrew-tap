# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.7.1/si_v6.7.1_darwin_arm64"
      sha256 "700d69876f93c992581de8d9b62b1d909051c2ba8c21d802af866f5427db23a3"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.7.1/si_v6.7.1_darwin_amd64"
      sha256 "e231aee6a1b31f78c6ece226c624849ed4bc71b43a7e51718a77eb5249aae3e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.7.1/si_v6.7.1_linux_arm64"
      sha256 "4ba5af4681b1d49503930e12ce616129475eee1aa76df5555fa4ea4b475124e3"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.7.1/si_v6.7.1_linux_amd64"
      sha256 "6778aa597626da66f6dae1d5e1b1a2165cf563699b72eaf881a2597f0527633b"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
