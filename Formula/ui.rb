class Ui < Formula
  desc "Universal monochrome UI foundation, design tokens, and living pattern catalog for DS7 web projects"
  homepage "https://github.com/ai-all-ai/ui"

  url "https://registry.npmjs.org/@ai.all/ui/-/ui-0.4.0-beta.3.tgz"
  sha256 "aaff82e0949fa8fd0c3f56b8dd9aa81608eac7d411f0285ad9766d81849c77cd"

  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "0.4.0-beta.3", shell_output("#{bin}/ui --version")
  end
end
