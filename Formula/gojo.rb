class Gojo < Formula
  desc "Declarative agent-workspace CLI with a local MCP gateway"
  homepage "https://github.com/gouravb20/gojo"
  url "https://github.com/gouravb20/gojo/archive/refs/tags/v0.41.0.tar.gz"
  sha256 "b12ad32dca991970b436d3274258bd42cde4fbf98c5ca8eb22f4b14923c3b4cf"
  license "MIT"

  depends_on "node"
  depends_on "python3"

  def install
    libexec.install Dir["*"]
    libexec.install ".env.example" # Dir[] skips dotfiles
    rm_f libexec/"gojo" # tag tarball materializes the repo's `gojo` symlink as a duplicate of gojo.mjs
    chmod 0755, libexec/"gojo.mjs"
    bin.install_symlink libexec/"gojo.mjs" => "gojo"
  end

  test do
    assert_match "gojo #{version}", shell_output("#{bin}/gojo --version")
  end
end
