class Gojo < Formula
  desc "Declarative agent-workspace CLI with a local MCP gateway"
  homepage "https://github.com/gouravb20/gojo"
  url "https://github.com/gouravb20/gojo/archive/refs/tags/v0.27.4.tar.gz"
  sha256 "cd9905deb424ba4574ce1c6e03218ef5202aa08af5d7355328f3777e6f7bc8c7"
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
