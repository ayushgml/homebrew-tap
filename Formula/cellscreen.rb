class Cellscreen < Formula
  desc "In silico perturbation screens with CellGemma E4B on Apple MLX or vLLM"
  homepage "https://github.com/ayushgml/cellscreen"
  url "https://files.pythonhosted.org/packages/b5/99/dabe8b930e3653f9f1cacbf6157b79be2e1b99a683bf1f2721bbda122d61/cellscreen-0.4.0.tar.gz"
  sha256 "ac3d2d0e1f63ee06f75be2f28e8060f5aa5283afa2edb94ed3466a48083bd8aa"
  license "Apache-2.0"

  depends_on "python@3.12"
  depends_on "uv"

  def install
    python3 = Formula["python@3.12"].opt_bin/"python3.12"
    uv = Formula["uv"].opt_bin/"uv"
    ENV["UV_CACHE_DIR"] = (buildpath/".uv-cache").to_s
    system uv, "venv", libexec, "--python", python3
    system uv, "pip", "install", "--python", libexec/"bin/python", buildpath
    bin.install_symlink libexec/"bin/cellscreen"
    bin.install_symlink libexec/"bin/cellscreen-server"
    bin.install_symlink libexec/"bin/cellscreen-fan"
  end

  test do
    assert_match "cellscreen #{version}", shell_output("#{bin}/cellscreen version")
    assert_match "tahoe", shell_output("#{bin}/cellscreen examples")
  end
end
