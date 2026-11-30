# Homebrew formula for the stetdoc command-line tool. This is a template, not a formula you can install as it stands.
#
# The release job in .github/workflows/release.yml fills the 0.9.6 and @SHA256_*@ placeholders from the release's
# `.sha256` files (see packaging/scripts/fill-formula.mjs) and attaches the result to the draft release as stetdoc.rb.
# To publish it, a maintainer copies that file into a tap repository, as Formula/stetdoc.rb in a repository named
# homebrew-tap. Nothing here pushes to a tap. See https://docs.brew.sh/Taps and https://docs.brew.sh/Formula-Cookbook.
#
# The archives hold a single directory, stetdoc-<triple>/, with the binary and the licence files in it. Homebrew enters
# that directory when it unpacks an archive, so the glob below finds the binary either way.
class Stetdoc < Formula
  desc "Turn a .docx into an agent-editable working copy and back, with real Word tracked changes"
  homepage "https://github.com/clauseo-ai/stetdoc"
  version "0.9.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/clauseo-ai/stetdoc/releases/download/v0.9.6/stetdoc-aarch64-apple-darwin.tar.gz"
      sha256 "85e4ca82baacc78f7b0b3cc0e4e441304868e0b1b1713474411cb31eb53b815e"
    end
    on_intel do
      url "https://github.com/clauseo-ai/stetdoc/releases/download/v0.9.6/stetdoc-x86_64-apple-darwin.tar.gz"
      sha256 "db2311ab7b673c76c3ff361a819dfdff07ce64291978cb474b1a7bd739687912"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clauseo-ai/stetdoc/releases/download/v0.9.6/stetdoc-aarch64-unknown-linux-musl.tar.gz"
      sha256 "720068584c44140cb7f36ee6f9e95a3ca4688e564be9073a419f97753251a32e"
    end
    on_intel do
      url "https://github.com/clauseo-ai/stetdoc/releases/download/v0.9.6/stetdoc-x86_64-unknown-linux-musl.tar.gz"
      sha256 "129bd2b74a87eb45f8718618d084dc9b295ed1b2d604de81cc9780651b6acec0"
    end
  end

  def install
    bin.install Dir["**/stetdoc"].first => "stetdoc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stetdoc --version")
  end
end
