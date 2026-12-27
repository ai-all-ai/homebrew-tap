class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"
  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.22.0.tgz"
  sha256 "e12b346893d5064a014d45af3368e0fa3c986f06112e07e88eccca976b6d4c64"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "2.22.0", shell_output("#{bin}/ds7 --version")
  end
end
