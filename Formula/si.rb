# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.13.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.2/si_v5.13.2_darwin_arm64"
      sha256 "16d4aff1b0c9ef00fd1dbf0cc50f9101407f6b02fd462a5bcceb2c0c11063efa"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.2/si_v5.13.2_darwin_amd64"
      sha256 "88d4db5881ba7bde540d913867f32aad09216da114ad94918a7640ab73f7e648"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.2/si_v5.13.2_linux_arm64"
      sha256 "ebd4b4a1ee6945307b498e821c095fcead2b09c490df6384643324a9f902eeab"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.13.2/si_v5.13.2_linux_amd64"
      sha256 "aac9832082f0e5d2947336caff4281da383dd14462f394f22090e0d0aaa0638b"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
