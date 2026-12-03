class Aiall < Formula
  desc "Unified project instructions for AI coding agents"
  homepage "https://github.com/ai-all-ai/aiall"
  url "https://registry.npmjs.org/@ai.all/aiall/-/aiall-1.3.0.tgz"
  sha256 "2f3768b989dc3a537c80d7f4a54624e260500d48dcf17ea3baf983d18498d8bd"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.3.0", shell_output("#{bin}/aiall --version")
  end
end
