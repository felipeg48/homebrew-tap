# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "7.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.0.0/si_v7.0.0_darwin_arm64"
      sha256 "ef94824ffca26185fa7e2bef5daa94932f0b7d9b010e6e407a3de3d23f43027f"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.0.0/si_v7.0.0_darwin_amd64"
      sha256 "1dea85eff88083c2cbb8372ef75f1427594e6bc93157a809abde490677a314b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.0.0/si_v7.0.0_linux_arm64"
      sha256 "6ed14605c20e3f930bc60de3067a6e2e4a9abc62d1c96d6689823addd98a66e0"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v7.0.0/si_v7.0.0_linux_amd64"
      sha256 "a0306fcd9f7e6e018b301de830a0c231031d4187e8ba1ee2bf043cc03b5d815c"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
