class Ui < Formula
  desc "Vue UI system with design tokens, Brandbook, and Nuxt developer tools"
  homepage "https://github.com/ai-all-ai/ui"
  url "https://registry.npmjs.org/@ai.all/ui/-/ui-1.6.0.tgz"
  sha256 "7274985e3277a37285ef690550b3df075d6218ebed88d4f7dbd6171b803e881e"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/ui --version")
  end
end
