# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "7.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.2/si_v7.2.2_darwin_arm64"
      sha256 "28788308cb7e6c96d9aaf4d8e95a0d8fb2b8a6bc5c7df32286663b3d3e98bf4b"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.2/si_v7.2.2_darwin_amd64"
      sha256 "972f80230a34057afeb3d2c86b7d53893fb046f5a980a40d915c6ee7ce689b24"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.2/si_v7.2.2_linux_arm64"
      sha256 "99b1c0dea3d24b58996fdd8b0ed87c8b1be502283542d3da4e781dbc2fe768aa"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.2/si_v7.2.2_linux_amd64"
      sha256 "8cb99d307e053f6add84fed3982139dbaa557d080f642d8de2e467efb091e8ad"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
