class Ds < Formula
  desc "Static-site build and delivery optimization engine for AI.ALL"
  homepage "https://github.com/ai-all-ai/ds"

  url "https://registry.npmjs.org/@ai.all/ds/-/ds-1.0.1.tgz"
  sha256 "754eab4ed8dba1a0daba580daa5448cb44fa728207946c0bff7f8ca23f53631a"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.0.1", shell_output("#{bin}/ds --version")
  end
end
