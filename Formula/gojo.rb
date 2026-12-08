class Gojo < Formula
  desc "Declarative agent-workspace CLI with a local MCP gateway"
  homepage "https://github.com/gouravb20/gojo"
  url "https://github.com/gouravb20/gojo/archive/refs/tags/v0.23.1.tar.gz"
  sha256 "e66d6603fbd5e306b5971395736f5b310665d148a708378c334ba86ea72e270f"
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
