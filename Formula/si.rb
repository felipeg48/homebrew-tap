# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.10.0/si_v5.10.0_darwin_arm64"
      sha256 "d180fe3d3e33d2d18ccbd788050391a47c236aaea5402aee59668cf0f3332ffe"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.10.0/si_v5.10.0_darwin_amd64"
      sha256 "8893b1318bb15566836643cc5233264d68fb0783f686e326b19d87385f0b80fc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.10.0/si_v5.10.0_linux_arm64"
      sha256 "00997b6e22f43e5c348d486862b45a5176bd9e548db5dcedab08b0fb80aa9bcd"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.10.0/si_v5.10.0_linux_amd64"
      sha256 "0cd22e2c73acda19e3c28692c521152a77827d4e583fa068a6a457aa567a8500"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
