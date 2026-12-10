class Ui < Formula
  desc "Universal monochrome UI foundation, design tokens, and living pattern catalog for DS7 web projects"
  homepage "https://github.com/ai-all-ai/ui"

  url "https://registry.npmjs.org/@ai.all/ui/-/ui-1.1.1.tgz"
  sha256 "2e1e4bc8197a785e2f28f437e15bc483ee96fbd497d31eee54af67e268b08f48"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.1.1", shell_output("#{bin}/ui --version")
  end
end
