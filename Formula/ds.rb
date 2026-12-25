class Ds < Formula
  desc "Static-site build and delivery optimization engine for AI.ALL"
  homepage "https://github.com/ai-all-ai/ds"
  url "https://registry.npmjs.org/@ai.all/ds/-/ds-1.1.2.tgz"
  sha256 "08c697ca1430f53782c18ea260aa1e92ab783b7182388cf4ec1bdc6f76e704eb"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.1.2", shell_output("#{bin}/ds --version")
  end
end
