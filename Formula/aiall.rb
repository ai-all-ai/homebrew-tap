class Aiall < Formula
  desc "Unified project instructions for AI coding agents"
  homepage "https://github.com/ai-all-ai/aiall"
  url "https://registry.npmjs.org/@ai.all/aiall/-/aiall-1.1.0.tgz"
  sha256 "725591bfaf45606de18a8e9aa66a2def9ace3d43d9420f6bc4cf90d28dacc8cb"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.1.0", shell_output("#{bin}/aiall --version")
  end
end
