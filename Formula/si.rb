# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "6.9.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.5/si_v6.9.5_darwin_arm64"
      sha256 "f60fed83fd6a4d5fa80d6d02e3e870d3da5f1cfb3d095091db276f7eb2689dce"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.5/si_v6.9.5_darwin_amd64"
      sha256 "a98d4689710596959af6f3b9906bef0ad94e2010184cee770b8ce2f0cfde7d8a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.5/si_v6.9.5_linux_arm64"
      sha256 "5c8bbabf46f9af37ed17e92383c80cf8385cd0eb85a4b7a8edb6b1193d0d0f9f"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v6.9.5/si_v6.9.5_linux_amd64"
      sha256 "1d9ab2e6d8dc5823a101347852c8294f109991bba0c5551781c1c74d7090ed07"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
