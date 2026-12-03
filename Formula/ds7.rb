class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"

  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.12.0.tgz"
  sha256 "80cf4ee37e7174057ee13e8a71755d838401502b7e016d38d01061f837be04f7"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "2.12.0", shell_output("#{bin}/ds7 --version")
  end
end
