class Ui < Formula
  desc "Universal monochrome UI foundation, design tokens, and living pattern catalog for DS7 web projects"
  homepage "https://github.com/ai-all-ai/ui"

  url "https://registry.npmjs.org/@ai.all/ui/-/ui-1.2.0.tgz"
  sha256 "8430d0e05cea54dd4079d9f3b275aa67cbac86cb9b84be2da9d4b7dabe625bb2"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.2.0", shell_output("#{bin}/ui --version")
  end
end
