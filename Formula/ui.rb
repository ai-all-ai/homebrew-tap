class Ui < Formula
  desc "Vue UI system with design tokens, Brandbook, and Nuxt developer tools"
  homepage "https://github.com/ai-all-ai/ui"
  url "https://registry.npmjs.org/@ai.all/ui/-/ui-1.6.2.tgz"
  sha256 "cb4ff67832bed04618786b9b4fb785267fa91ae6b3c072ed465aef58cbfce01f"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.6.2", shell_output("#{bin}/ui --version")
  end
end
