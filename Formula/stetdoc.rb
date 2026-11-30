# Homebrew formula for the stetdoc command-line tool. This is a template, not a formula you can install as it stands.
#
# The release job in .github/workflows/release.yml fills the 0.9.5 and @SHA256_*@ placeholders from the release's
# `.sha256` files (see packaging/scripts/fill-formula.mjs) and attaches the result to the draft release as stetdoc.rb.
# To publish it, a maintainer copies that file into a tap repository, as Formula/stetdoc.rb in a repository named
# homebrew-tap. Nothing here pushes to a tap. See https://docs.brew.sh/Taps and https://docs.brew.sh/Formula-Cookbook.
#
# The archives hold a single directory, stetdoc-<triple>/, with the binary and the licence files in it. Homebrew enters
# that directory when it unpacks an archive, so the glob below finds the binary either way.
class Stetdoc < Formula
  desc "Turn a .docx into an agent-editable working copy and back, with real Word tracked changes"
  homepage "https://github.com/clauseo-ai/stetdoc"
  version "0.9.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/clauseo-ai/stetdoc/releases/download/v0.9.5/stetdoc-aarch64-apple-darwin.tar.gz"
      sha256 "f6123c0448712682c67484abc726e4ff4450ae04252e78e065b6c2eb05ce8804"
    end
    on_intel do
      url "https://github.com/clauseo-ai/stetdoc/releases/download/v0.9.5/stetdoc-x86_64-apple-darwin.tar.gz"
      sha256 "b659c9c5ec8f1f56eceab1aeac7372cf9c30b1ed04d8a7180675c982e4b1bc0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/clauseo-ai/stetdoc/releases/download/v0.9.5/stetdoc-aarch64-unknown-linux-musl.tar.gz"
      sha256 "786bc6581607fa76b724ef7904664b3234fb4b3a13f0dfa08d1dfd1964ad9b07"
    end
    on_intel do
      url "https://github.com/clauseo-ai/stetdoc/releases/download/v0.9.5/stetdoc-x86_64-unknown-linux-musl.tar.gz"
      sha256 "584630f47941bebb5de58ef32c6c196aa04ae12ce127794fd45d2fa18b36dbf4"
    end
  end

  def install
    bin.install Dir["**/stetdoc"].first => "stetdoc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stetdoc --version")
  end
end
