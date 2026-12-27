class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"
  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.22.2.tgz"
  sha256 "202ad7060c7bfea3126bdc5012850c37a25ae1642076a2702905e47024c7e03b"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "2.22.2", shell_output("#{bin}/ds7 --version")
  end
end
