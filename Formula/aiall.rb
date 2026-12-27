class Aiall < Formula
  desc "Unified project instructions for AI coding agents"
  homepage "https://github.com/ai-all-ai/aiall"
  url "https://registry.npmjs.org/@ai.all/aiall/-/aiall-1.7.0.tgz"
  sha256 "16731e5dd32c97a610d864b38e7444bccbc253bee03f01e7103f11cd4f38c989"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.7.0", shell_output("#{bin}/aiall --version")
  end
end
