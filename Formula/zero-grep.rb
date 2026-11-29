class ZeroGrep < Formula
  desc "Fast, indexed Rust code search with regex verification"
  homepage "https://github.com/ml-lubich/zero-grep"
  url "https://github.com/ml-lubich/zero-grep/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "24a4de0573e058edf9bd9652f91fb853444d87766c037e8ba1351e6615859ed4"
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
