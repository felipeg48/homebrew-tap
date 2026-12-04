# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.14.0/si_v5.14.0_darwin_arm64"
      sha256 "1f09c516c2d29f847748d7f462137624e1b3852c57e6e42c63aeacecf2b45e48"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.14.0/si_v5.14.0_darwin_amd64"
      sha256 "668a4c45be89e2dc3d8c1c350177d71937bb30d4b28d36a669438ac42a0538c7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.14.0/si_v5.14.0_linux_arm64"
      sha256 "cd41a5462a981bcd04e71af3482f882a4b9f59cc23ae444842a87daa9a80db76"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.14.0/si_v5.14.0_linux_amd64"
      sha256 "935a106362e31f7e6790a85511fabe26cc972846bea676a2401ddebed6dee25c"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
