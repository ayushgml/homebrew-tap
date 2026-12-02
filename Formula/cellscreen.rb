class Cellscreen < Formula
  desc "In silico perturbation screens with CellGemma E4B on Apple MLX or vLLM"
  homepage "https://github.com/ayushgml/cellscreen"
  url "https://files.pythonhosted.org/packages/30/71/c95eadce36f7155e00d092332236419c35c780aea899f9763b8d173d8659/cellscreen-0.1.0.tar.gz"
  sha256 "9f907733016e5258f2b980708b403d2a8f584ca58a8e2676046c7c8be87f6378"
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
