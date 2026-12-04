# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.2.0/si_v5.2.0_darwin_arm64"
      sha256 "1833f43a843756d5865bf25efabdc935d4e13070af2ff6250044cc2bbd282bfa"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.2.0/si_v5.2.0_darwin_amd64"
      sha256 "758285014d3bfdc70591da19ec36085493a3111b7c9c32f0a0008addb581fa49"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.2.0/si_v5.2.0_linux_arm64"
      sha256 "7580f0adcad87534e536f79810cf173530c0bd75c3bd63ca053c10965dda865a"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.2.0/si_v5.2.0_linux_amd64"
      sha256 "bf6e4a55172a7e399ed581af29641ed9716d8da80cbcf564a7f071c547a6b073"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
