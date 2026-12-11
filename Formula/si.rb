# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.15.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.5/si_v5.15.5_darwin_arm64"
      sha256 "391a529285e16f8062449b73716dadfe9354d578d36433b2aade07341dd29bce"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.5/si_v5.15.5_darwin_amd64"
      sha256 "65f936638bef08d280341a08034a6964e89e05d303cb8a2fd3c592de727c1eae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.5/si_v5.15.5_linux_arm64"
      sha256 "e5bc3c788009af60347b6d019150eefd7b4c64486eeb09d0148f11feecd12b01"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.15.5/si_v5.15.5_linux_amd64"
      sha256 "b939e6fe54644b8eea52b229c2ddf94d91bda57f4c56cc65c8b32db367702cb7"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
