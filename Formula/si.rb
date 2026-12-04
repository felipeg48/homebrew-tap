# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.0.1/si_v5.0.1_darwin_arm64"
      sha256 "18af18be4d68e9831de012a650b113ba845007eddda0232b9e86178a5c3507f1"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.0.1/si_v5.0.1_darwin_amd64"
      sha256 "1faf109b9df7a5999ce573104c6d821391c721e0e4f6038247f2a056e9b42d33"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.0.1/si_v5.0.1_linux_arm64"
      sha256 "5a1564ea739b8f9f8af3f4473ec4d6cf616fca91e7de98667dbb4e9c4f95aaf5"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.0.1/si_v5.0.1_linux_amd64"
      sha256 "5693df321ccfcf70ffb8c68b3fce12f8f82750489131b6610ad60695103a99ef"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
