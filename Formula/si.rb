# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "7.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.0/si_v7.2.0_darwin_arm64"
      sha256 "c260e07f8aa76a5a8070e3d1764f0cca235d3f756d57e0d19b19effaa906b147"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.0/si_v7.2.0_darwin_amd64"
      sha256 "c58e8ce0142f24153ffc727f577ffb2e264226341e34976dec2f8a925c8252a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.0/si_v7.2.0_linux_arm64"
      sha256 "4aee8e20527781c5f6ae4aed14f702a5289f5ebec6e41f1cf50ca5ff17eb63a1"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.0/si_v7.2.0_linux_amd64"
      sha256 "6c68cf3426e76bcd4cb058e858e647cc91ae644dae43ca3a7e1d3975e66a5213"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
