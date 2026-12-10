class Aiall < Formula
  desc "Unified project instructions for AI coding agents"
  homepage "https://github.com/ai-all-ai/aiall"
  url "https://registry.npmjs.org/@ai.all/aiall/-/aiall-1.4.1.tgz"
  sha256 "f48b3b3b06117dabef409ea52a0a7344ff90d14904d2f68efb5d06e94a787abf"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.4.1", shell_output("#{bin}/aiall --version")
  end
end
