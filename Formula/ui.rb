class Ui < Formula
  desc "Vue UI system with design tokens, Brandbook, and Nuxt developer tools"
  homepage "https://github.com/ai-all-ai/ui"
  url "https://registry.npmjs.org/@ai.all/ui/-/ui-1.6.3.tgz"
  sha256 "1b813f95600bcd47199abeb099593563a824efdd3432c367e2832f4024fe0631"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.6.3", shell_output("#{bin}/ui --version")
  end
end
