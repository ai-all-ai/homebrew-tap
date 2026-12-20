class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"

  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.17.0.tgz"
  sha256 "2d65984b6fbe7f03c6c85e01bf493668ec553672e125c3c81d13e777371e7810"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "2.17.0", shell_output("#{bin}/ds7 --version")
  end
end
