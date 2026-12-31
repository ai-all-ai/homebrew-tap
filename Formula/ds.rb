class Ds < Formula
  desc "Static-site build and delivery optimization engine for AI.ALL"
  homepage "https://github.com/ai-all-ai/ds"
  url "https://registry.npmjs.org/@ai.all/ds/-/ds-1.1.6.tgz"
  sha256 "9f8e92ea80bb0fec591ef3070f3f6af82851f6c481b9b4aef6d81ea062d98d0f"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.1.6", shell_output("#{bin}/ds --version")
  end
end
