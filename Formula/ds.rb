class Ds < Formula
  desc "Static-site build and delivery optimization engine for AI.ALL"
  homepage "https://github.com/ai-all-ai/ds"

  url "https://registry.npmjs.org/@ai.all/ds/-/ds-1.0.0.tgz"
  sha256 "e76dcee1aab8fb988cbc74048236f712cde5e3c0b0258d5ab9e88049e5bd5481"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/ds --version")
  end
end
