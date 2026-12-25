class Ui < Formula
  desc "Vue UI system with design tokens, Brandbook, and Nuxt developer tools"
  homepage "https://github.com/ai-all-ai/ui"
  url "https://registry.npmjs.org/@ai.all/ui/-/ui-1.3.0.tgz"
  sha256 "1e35f4cd3e1658ed8d2252d0933dc32eb152a11db9d34a5bbfae41fe5d10d9dd"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "1.3.0", shell_output("#{bin}/ui --version")
  end
end
