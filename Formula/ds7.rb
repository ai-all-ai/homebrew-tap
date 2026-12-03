class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"


  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.11.0.tgz"
  sha256 "8c929da67c056b59d51a85e2ec9f9f4a5e945a885cba26ca8886860e703d3932"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do


    assert_match "2.11.0", shell_output("#{bin}/ds7 --version")


  end
end
