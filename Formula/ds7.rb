class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"

  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.16.0.tgz"
  sha256 "aa98fcae93d79b6e77c07024f684f3881f6e40a8bdc64b2ffc7c20099d247d56"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "2.16.0", shell_output("#{bin}/ds7 --version")
  end
end
