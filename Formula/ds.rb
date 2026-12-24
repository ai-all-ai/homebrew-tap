class Ds < Formula
  desc "Static-site build and delivery optimization engine for AI.ALL"
  homepage "https://github.com/ai-all-ai/ds"

  url "https://registry.npmjs.org/@ai.all/ds/-/ds-1.1.0.tgz"
  sha256 "eff255af937e9e8338f3c6f0e17ecbaf07ff66bfae4d06d09795f407c990c50f"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.1.0", shell_output("#{bin}/ds --version")
  end
end
