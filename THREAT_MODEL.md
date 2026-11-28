# Threat Model — Official Homebrew Tap

## Assets Protected
1. Formula integrity (`Formula/*.rb`) and pinned SHA-256 tarball digests.
2. Downstream developer workstations installing TITAN CLIs via Homebrew on macOS and Linux.

## Primary Threats & Controls
- **Upstream Tarball Tampering:** Every formula pins an immutable HTTPS release URL plus a verified SHA-256 digest checked by Homebrew prior to extraction.
- **Transitive Dependency Compromise:** Both `titan-statutory-cli` (zero npm runtime dependencies) and `scitt-time-anchor` (Python stdlib only) ship with zero third-party runtime packages.
- **CI/CD Workflow Poisoning:** All GitHub Actions are pinned to full 40-character commit SHAs with minimal read-only `permissions`.
- **Formula Injection / Syntax Regression:** Automated Ruby syntax checks, SHA-256 format verification, and `tests/test_formulas.py` run on every push and pull request.
