class Cellscreen < Formula
  desc "In silico perturbation screens with CellGemma E4B on Apple MLX or vLLM"
  homepage "https://github.com/ayushgml/cellscreen"
  url "https://files.pythonhosted.org/packages/05/b5/5e51e08a859a6f94de4842b96e2db278f619b6a68d1750134ccb5d884e70/cellscreen-0.6.0.tar.gz"
  sha256 "ab803f1c279f16c381e27753077e7882a894bfe3af3415e9e7d20e79a5b882b2"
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
    assert_match "BT-474", shell_output("#{bin}/cellscreen learn --cancer breast --drug paclitaxel")
  end
end
