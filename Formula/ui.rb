class Ui < Formula
  desc "Universal monochrome UI foundation, design tokens, and living pattern catalog for DS7 web projects"
  homepage "https://github.com/ai-all-ai/ui"

  url "https://registry.npmjs.org/@ai.all/ui/-/ui-1.1.0.tgz"
  sha256 "9e23ca72618b3f2f5025af01e1705f13a889fc16fe5bd93f006bc30b18a8e08c"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.1.0", shell_output("#{bin}/ui --version")
  end
end
