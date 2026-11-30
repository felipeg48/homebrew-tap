# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.0/si_v4.6.0_darwin_arm64"
      sha256 "321ad11dd27ea9480cf6b6d4287503ebdd23ee31a7114879d2029eef3bf2fd82"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.0/si_v4.6.0_darwin_amd64"
      sha256 "c71d9925e7b1fe872adb0410b236cecb6bbbffa4b76eb827240e474d664dfc4f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.0/si_v4.6.0_linux_arm64"
      sha256 "8e6f1d61365d3a9bd6c0731ab1cb8e125333635d521f1f07a9e4480320c1da0c"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.6.0/si_v4.6.0_linux_amd64"
      sha256 "9c856a849ccc5c999fbfd955bca3208da9a4100498e406d06a080bd724588224"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
