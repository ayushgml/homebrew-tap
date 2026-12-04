class Cellscreen < Formula
  desc "In silico perturbation screens with CellGemma E4B on Apple MLX or vLLM"
  homepage "https://github.com/ayushgml/cellscreen"
  url "https://files.pythonhosted.org/packages/c4/2e/3d3920ca5213b3404b7b8e4c7b55723001ee4a63799efe663ffe17474321/cellscreen-0.5.0.tar.gz"
  sha256 "f79b124f19253d40ff06e24adf91b819bd55e6dacee2b57620a6432c9d555854"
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
