class Ds < Formula
  desc "Static-site build and delivery optimization engine for AI.ALL"
  homepage "https://github.com/ai-all-ai/ds"
  url "https://registry.npmjs.org/@ai.all/ds/-/ds-1.1.3.tgz"
  sha256 "31f10bee22674755066f55c0187b6903833abe922079ecda68b34cdff9e6a614"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.1.3", shell_output("#{bin}/ds --version")
  end
end
