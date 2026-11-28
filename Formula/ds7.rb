class Ds7 < Formula
  desc "Web architecture standard and quality gates for AI coding agents"
  homepage "https://github.com/ai-all-ai/ds7"

  url "https://registry.npmjs.org/@ai.all/ds7/-/ds7-2.9.1.tgz"
  sha256 "fda48a04b447211326368e02ca22699c4d374b76c66c9197d9db50f6d83adb3f"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do

    assert_match "2.9.1", shell_output("#{bin}/ds7 --version")

  end
end
