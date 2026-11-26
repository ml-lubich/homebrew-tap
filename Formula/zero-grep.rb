class ZeroGrep < Formula
  desc "Fast, indexed Rust code search with regex verification"
  homepage "https://github.com/ml-lubich/zero-grep"
  url "https://github.com/ml-lubich/zero-grep/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "f30ec374c444713b21423382a6c7ba2da5022c226e87118a9db04c4c161e19da"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    sample = testpath/"sample.rs"
    sample.write("let needle = 1;\n")
    assert_match "needle", shell_output("#{bin}/zg --no-index needle #{sample}")
  end
end
