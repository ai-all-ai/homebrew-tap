class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"

  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.13.0.tgz"
  sha256 "af65ad7346ec8b55b5d14f5ab20f2611801ce4fd81f052cbe6b76da215c3156b"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "2.13.0", shell_output("#{bin}/ds7 --version")
  end
end
