# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.8.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.1/si_v6.8.1_darwin_arm64"
      sha256 "51b12575d8e3648cbcb7bb9ff37174b5321c11447a901414fe2d2a5b50856bf8"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.1/si_v6.8.1_darwin_amd64"
      sha256 "d92a8349af9db58a29bd432d2a9db427e0a44cb9682af30e4984fcb920ec0a67"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.1/si_v6.8.1_linux_arm64"
      sha256 "d944bdf6f3a3aae341feb85b9b8f3f5f07dfd56df16eea9acd65278846e1a343"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.8.1/si_v6.8.1_linux_amd64"
      sha256 "e7f999a67fd01f30948a868b9c2e31d5a2dee338988108310f8739e260e0769d"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
