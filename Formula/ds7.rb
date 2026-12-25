class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"
  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.19.0.tgz"
  sha256 "3cbc8687a0438cea30f40603dd7e28979cf3f3bdda03ff3aff5c16836c3247ef"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "2.19.0", shell_output("#{bin}/ds7 --version")
  end
end
