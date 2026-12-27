class CorralHerdr < Formula
  include Language::Python::Virtualenv

  desc "Round up your projects into herdr workspaces"
  homepage "https://github.com/chocs-cat/corral"
  url "https://files.pythonhosted.org/packages/3f/f4/d9f2864aeaf8de50688ab4e9f414dc7746d6d260da43d9593e1a6caf1fbf/corral_herdr-0.25.0.tar.gz"
  sha256 "e17a66d8848123fde5562dfdea35b2e26914bb3b9d39532d9fbdd8f661cfe3c5"
  license "MIT"

  depends_on "python@3.14"

  conflicts_with "corral", because: "both install a `corral` binary"

  resource "catkit-py" do
    url "https://files.pythonhosted.org/packages/e3/1b/f561cccc1f1e5e8c11ae5fb843b0ab6565c5618520b47d826a6ab8502426/catkit_py-0.1.0-py3-none-any.whl"
    sha256 "225748ec8302efbb78a3262232e3bf532e1f74e06be696bab106cccf766accbd"
  end

  resource "linkify-it-py" do
    url "https://files.pythonhosted.org/packages/13/d4/1152d1c7ab42d8b908be64fd200ddc870dc9d4925e951198702084aa1a7d/linkify_it_py-2.2.0-py3-none-any.whl"
    sha256 "3adc40eb5af300b2605fcfdb968c24e1d780a90f1f2221af7c15e5111e94d443"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/b3/81/4da04ced5a082363ecfa159c010d200ecbd959ae410c10c0264a38cac0f5/markdown_it_py-4.2.0-py3-none-any.whl"
    sha256 "9f7ebbcd14fe59494226453aed97c1070d83f8d24b6fc3a3bcf9a38092641c4a"
  end

  resource "mdit-py-plugins" do
    url "https://files.pythonhosted.org/packages/a5/69/6da5581c6a7fede7dc261bf4e67d6adca4196f176b43288b55b3db395b6e/mdit_py_plugins-0.6.1-py3-none-any.whl"
    sha256 "214c82fb2ac524472ab6a5bcab1de80f73b50443e187f401bfd77efbc7c6481d"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl"
    sha256 "84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/ec/2b/69de6317fbf48865bb12aa56c9cfcfff46b3add0cd45250725d96146dce0/platformdirs-4.11.12-py3-none-any.whl"
    sha256 "b1ba966ac76153d9985a0787ffab951e7c18416189873d4e4ddb2c8a04a0a254"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/71/46/17f022dd3e953bf20a04a028a21ec746d942f8d2af30fa0f124fa0e6a684/pygments-2.21.0-py3-none-any.whl"
    sha256 "2363c69b61c4a97c838da3b130dcd6468f4848992b21a82f2a63ec34377137d9"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/82/3b/64d4899d73f91ba49a8c18a8ff3f0ea8f1c1d75481760df8c68ef5235bf5/rich-15.0.0-py3-none-any.whl"
    sha256 "33bd4ef74232fb73fe9279a257718407f169c09b78a87ad3d296f548e27de0bb"
  end

  resource "textual" do
    url "https://files.pythonhosted.org/packages/fb/be/35261223d9416a0751cdff1c7b4a6f881387218a12d439fe22fefebc8c04/textual-8.2.8-py3-none-any.whl"
    sha256 "267375fd402dc8d981457212efa71f0e3365fd17bba144ba9bb3ed7563cb374a"
  end

  resource "tomlkit" do
    url "https://files.pythonhosted.org/packages/c3/49/6b0a22e69c844c0b18cb66c206bdd791693d0cf845badc5f84e6448f2192/tomlkit-0.15.3-py3-none-any.whl"
    sha256 "a83ce6de3b648e68dd9b50aabadad749ba823eb58b1d026f3c0a283c4767a9c1"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl"
    sha256 "481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8"
  end

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      corral drives herdr (https://herdr.dev), which is not installed as a
      dependency so that installing corral never upgrades a running herdr:
        brew install herdr

      Its utility tab runs yazi (a file manager) and lazygit (a git UI) when
      they're installed. `corral tools` shows their status, and
        corral tools install
      installs the missing ones.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corral --version")
    (testpath/"Code/demo/.git").mkpath
    ENV["XDG_CONFIG_HOME"] = testpath/"config"
    assert_match "sonnet", shell_output("#{bin}/corral models")
    projects = shell_output("#{bin}/corral ls --json --root #{testpath}/Code")
    assert_match "\"project\": \"demo\"", projects
  end
end
