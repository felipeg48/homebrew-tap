# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.8.0/si_v5.8.0_darwin_arm64"
      sha256 "2ec0c29092554c0c101ce8e5f387a4c55cc6f9f111d92f895fb582989cb6c52b"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.8.0/si_v5.8.0_darwin_amd64"
      sha256 "3edb9f67bd548d8de46c291fbe6314810693c3cf124637fc6e6b4e2114dbb041"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.8.0/si_v5.8.0_linux_arm64"
      sha256 "23d15494949953ab32ed53721294cf113a21233f3b9175008c7e46608eb978f7"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.8.0/si_v5.8.0_linux_amd64"
      sha256 "9333ad3d76f8687f58c9e15baecf451f99bff790243cfbe6eb3c060582cc68c0"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
