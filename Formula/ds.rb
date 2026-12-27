class Ds < Formula
  desc "Static-site build and delivery optimization engine for AI.ALL"
  homepage "https://github.com/ai-all-ai/ds"
  url "https://registry.npmjs.org/@ai.all/ds/-/ds-1.1.5.tgz"
  sha256 "2e32bb394314a7008903402309aefb2fb2defa0322d9572cf90c3f25ecc58486"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.1.5", shell_output("#{bin}/ds --version")
  end
end
