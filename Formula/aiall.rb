class Aiall < Formula
  desc "Unified project instructions for AI coding agents"
  homepage "https://github.com/ai-all-ai/aiall"
  url "https://registry.npmjs.org/@ai.all/aiall/-/aiall-1.5.0.tgz"
  sha256 "964f8feb45a4d50f864dcf9717443deea23c28e5601704953c273e2650576c11"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.5.0", shell_output("#{bin}/aiall --version")
  end
end
