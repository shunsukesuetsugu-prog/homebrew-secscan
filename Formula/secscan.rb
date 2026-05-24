class Secscan < Formula
  include Language::Python::Virtualenv

  desc "Multi-scanner security CLI — deps/sast/secrets/dast/iast/sbom/image/apifuzz/supply/config"
  homepage "https://github.com/shunsukesuetsugu-prog/secscan"
  url "https://files.pythonhosted.org/packages/d5/6d/7b28d123696795b780e3123eca5f617e9efc89940988c09535b03bf79099/shun_secscan-0.19.0.tar.gz"
  sha256 "83effac6e9ef6238b65b8e0f7c4c7359b504956a88cfbf4dd216cb56d3b636b5"
  license "MIT"

  depends_on "python@3.12"

  # Runtime dependencies declared in pyproject.toml.
  # ``brew update-python-resources Formula/secscan.rb`` keeps these
  # pinned in sync with PyPI; do not edit by hand on a routine bump.
  resource "psutil" do
    url "https://files.pythonhosted.org/packages/aa/c6/d1ddf4abb55e93cebc4f2ed8b5d6dbad109ecb8d63748dd2b20ab5e57ebe/psutil-7.2.2.tar.gz"
    sha256 "0746f5f8d406af344fd547f1c8daa5f5c33dbc293bb8d6a16d80b4bb88f59372"
  end

  resource "PyYAML" do
    url "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz"
    sha256 "d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    # The CLI command name is ``secscan`` even though the PyPI
    # distribution is ``shun-secscan`` (see secscan README — the
    # bare name was blocked by PyPI's similarity gate against an
    # unrelated package). The version banner is a sufficient
    # liveness check; deeper scanner subcommands need external
    # tools (gitleaks, semgrep, docker, ...) that brew test
    # cannot rely on.
    assert_match "secscan 0.19.0", shell_output("#{bin}/secscan --version")
    # ``--help`` succeeds and lists every registered scanner.
    help_text = shell_output("#{bin}/secscan --help")
    %w[secrets deps sast dast config image sbom apifuzz iast supply all baseline].each do |sub|
      assert_match sub, help_text
    end
  end
end
