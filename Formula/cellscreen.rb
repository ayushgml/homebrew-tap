class Cellscreen < Formula
  desc "In silico perturbation screens with CellGemma E4B on Apple MLX or vLLM"
  homepage "https://github.com/ayushgml/cellscreen"
  url "https://files.pythonhosted.org/packages/5f/2f/ebd77a4b571dd4d46371ccb10a51aecb73aa32214d63c8e38ef60f6a081a/cellscreen-0.2.0.tar.gz"
  sha256 "13ef2c68ec00fede2fe63aacb33a8002089f9449ce8d1686e5e9695a292d6435"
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
