class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"


  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.10.0.tgz"
  sha256 "0b35f7f69e4adecb161bff40b381b5eec080fc2b43e9f6ae742e4cdb89626984"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do


    assert_match "2.10.0", shell_output("#{bin}/ds7 --version")


  end
end
