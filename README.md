# homebrew-secscan

Homebrew tap for [secscan](https://github.com/shunsukesuetsugu-prog/secscan)
— a cross-project vulnerability scanning CLI for Web and Python projects.

## Install

```sh
brew tap shunsukesuetsugu-prog/secscan
brew install secscan
```

Or in a single command:

```sh
brew install shunsukesuetsugu-prog/secscan/secscan
```

## Verify

```sh
secscan --version           # → secscan 0.19.0
secscan --help              # lists all 11 subcommands
```

## What it ships

The `secscan` command, which wraps and aggregates output from:

| Subcommand | External tool required (not bundled) |
| ---------- | ------------------------------------- |
| `secrets`  | `gitleaks` (`brew install gitleaks`) |
| `deps`     | `npm` / `pnpm` / `yarn` (Node deps) — pip-audit installed by Python extras |
| `sast`     | `semgrep` (Python extra: `pip install semgrep`) |
| `dast`     | Docker + OWASP ZAP image (auto-pulled) |
| `config`   | Docker + Trivy image (auto-pulled) |
| `image`    | Docker + Trivy image (auto-pulled) |
| `sbom`     | Docker + Syft/Grype images (auto-pulled) |
| `apifuzz`  | Docker + Schemathesis image (auto-pulled) |
| `iast`     | `pyrasp` in the operator's Python env |
| `supply`   | `cosign` CLI for image-signature verification |
| `all`      | (aggregate of all of the above that have prerequisites met) |

## Where the package comes from

The Homebrew formula installs the
[`shun-secscan`](https://pypi.org/project/shun-secscan/) PyPI package
into an isolated `python@3.12` virtualenv, then exposes the `secscan`
command. The CLI and Python import names are `secscan`; only the PyPI
distribution name is `shun-secscan` (the bare name was blocked by
PyPI's name-policy similarity gate against an unrelated package).

## Updating

After a new `shun-secscan` release on PyPI, re-pin the formula:

```sh
brew update-python-resources Formula/secscan.rb
# verify
brew test Formula/secscan.rb
git commit -am "secscan X.Y.Z"
git push
```
