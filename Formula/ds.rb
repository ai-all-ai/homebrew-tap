class Ds < Formula
  desc "Static-site build and delivery optimization engine for AI.ALL"
  homepage "https://github.com/ai-all-ai/ds"

  url "https://registry.npmjs.org/@ai.all/ds/-/ds-0.1.0-beta.0.tgz"
  sha256 "668a0b78890d46d624d3ce281b7e3209c4b135c1a6dba0faf5c0c28752789d55"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "0.1.0-beta.0", shell_output("#{bin}/ds --version")
  end
end
