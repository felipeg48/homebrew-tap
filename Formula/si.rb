# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "7.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.1/si_v7.2.1_darwin_arm64"
      sha256 "0f838c43e2b2374444a516fa8f0a3c33407dde54ca85d829b5dbdc1ba301b9a8"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.1/si_v7.2.1_darwin_amd64"
      sha256 "a3cd52c593d9397112eaff12b38f7b97bec9d4a451a55e4a8f38e013cb831de8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.1/si_v7.2.1_linux_arm64"
      sha256 "2c18290a00d904e9fb9dbb8ba150251bdb79a2705ebbc947c880b027f2aa5e9a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.2.1/si_v7.2.1_linux_amd64"
      sha256 "9d271379ea485476258ed0d798fc099ac089a2c94f217b33a1a89ff51957fdc9"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
