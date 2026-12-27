class Aiall < Formula
  desc "Unified project instructions for AI coding agents"
  homepage "https://github.com/ai-all-ai/aiall"
  url "https://registry.npmjs.org/@ai.all/aiall/-/aiall-1.7.1.tgz"
  sha256 "2281f577395cfa64c66fed625bbf60b54a4d65049983bcf5558b9b36951b9a17"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.7.1", shell_output("#{bin}/aiall --version")
  end
end
