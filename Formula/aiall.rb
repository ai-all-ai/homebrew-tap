class Aiall < Formula
  desc "Unified project instructions for AI coding agents"
  homepage "https://github.com/ai-all-ai/aiall"
  url "https://registry.npmjs.org/@ai.all/aiall/-/aiall-1.4.0.tgz"
  sha256 "7245f1949f56f8ccf847da2bc265c35bc6baeb96c4202340e6d78571595cc41b"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.4.0", shell_output("#{bin}/aiall --version")
  end
end
