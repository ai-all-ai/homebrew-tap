class Ui < Formula
  desc "Universal monochrome UI foundation, design tokens, and living pattern catalog for DS7 web projects"
  homepage "https://github.com/ai-all-ai/ui"

  url "https://registry.npmjs.org/@ai.all/ui/-/ui-0.4.0-beta.4.tgz"
  sha256 "987414f53e813e8213d9943378420ac0cca7744b0c0af2ad51b01f2894b2762f"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "0.4.0-beta.4", shell_output("#{bin}/ui --version")
  end
end
