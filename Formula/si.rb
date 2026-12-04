# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "5.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.4.0/si_v5.4.0_darwin_arm64"
      sha256 "89f756cb1b01cd0bf41d7d9f6234f3cbabeee979328c73d270803ca6fdb88866"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.4.0/si_v5.4.0_darwin_amd64"
      sha256 "ea26d82bb15c0a64deffd644c653956cdc53de5c0bd308ef5be09ace62dfe67a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.4.0/si_v5.4.0_linux_arm64"
      sha256 "ec512488d80257cabc8d0718f9e12aee9b22980a6d55f8fa06cb68fa6a74d6a1"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v5.4.0/si_v5.4.0_linux_amd64"
      sha256 "a07d1cdb2dc2eb592e7442ee9aec264ca5d6af8ef60d3d9403644ce58e156152"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
