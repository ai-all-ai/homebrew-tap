class Ui < Formula
  desc "Universal monochrome UI foundation, design tokens, and living pattern catalog for DS7 web projects"
  homepage "https://github.com/ai-all-ai/ui"

  url "https://registry.npmjs.org/@ai.all/ui/-/ui-1.0.0.tgz"
  sha256 "e546b6c4681762ef8ce51846a0d8b1cbb13f7209c9a96bf22cd5ffab0f0507d7"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/ui --version")
  end
end
