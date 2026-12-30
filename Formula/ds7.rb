class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"
  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.22.3.tgz"
  sha256 "b649aefde6ab922750c56e6ff89025e8c4396cff76f7e74bbbb95aa3f547f8e2"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "2.22.3", shell_output("#{bin}/ds7 --version")
  end
end
