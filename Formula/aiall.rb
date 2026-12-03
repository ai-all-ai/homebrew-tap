class Aiall < Formula
  desc "Unified project instructions for AI coding agents"
  homepage "https://github.com/ai-all-ai/aiall"
  url "https://registry.npmjs.org/@ai.all/aiall/-/aiall-1.2.0.tgz"
  sha256 "c400694934e6097fa86ba49600f2f339228f8cd5c503e0ed0144ff31d9ee811e"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.2.0", shell_output("#{bin}/aiall --version")
  end
end
