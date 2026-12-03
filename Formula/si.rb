# Written by simple-ideas' packaging/homebrew.sh on every release; do not edit.
class Si < Formula
  desc "Markdown into animated, fluid HTML slide decks, articles, guides and mind maps"
  homepage "https://github.com/felipeg48/simple-ideas"
  version "4.12.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.12.1/si_v4.12.1_darwin_arm64"
      sha256 "6a28fff3664573f04093c26645ce85b7d666e10e3744cf582ecc4506a471384b"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.12.1/si_v4.12.1_darwin_amd64"
      sha256 "808ba50abe3e03d479ec9e5a8d63664d4421cf4c22fe686c26f493acc0be69f4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.12.1/si_v4.12.1_linux_arm64"
      sha256 "be4763571f5bd283946ba90079bc5afd164e7bc5bc4f3f90d11a57a2c1c374c3"
    end
    on_intel do
      url "https://github.com/felipeg48/simple-ideas/releases/download/v4.12.1/si_v4.12.1_linux_amd64"
      sha256 "cd006f0259c418d5a2a984ded11f59d0a64a535d7919acd7de621fa4f98d1121"
    end
  end

  def install
    bin.install Dir["si_v*"].first => "si"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/si --version")
  end
end
