class Gojo < Formula
  desc "Declarative agent-workspace CLI with a local MCP gateway"
  homepage "https://github.com/gouravb20/gojo"
  url "https://github.com/gouravb20/gojo/archive/refs/tags/v0.32.0.tar.gz"
  sha256 "6ec99df1a14b9c8431efc0a7b6ae5ba2d5342179e5302e91fd642fc61384e0a8"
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
