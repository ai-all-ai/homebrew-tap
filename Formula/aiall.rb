class Aiall < Formula
  desc "Unified project instructions for AI coding agents"
  homepage "https://github.com/ai-all-ai/aiall"
  url "https://registry.npmjs.org/@ai.all/aiall/-/aiall-1.7.2.tgz"
  sha256 "8f3e3a8f02e08127594369da76459bb1b7e851a7ed97e352e5123bb6f4795eb0"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.7.2", shell_output("#{bin}/aiall --version")
  end
end
