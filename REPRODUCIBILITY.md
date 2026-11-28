# Reproducibility & Verification Guide

Every formula in this tap pins an immutable upstream release archive with its exact SHA-256 digest:

1. Verify `SHA256SUMS.txt` against repository files:
   ```bash
   shasum -a 256 -c SHA256SUMS.txt
   ```
2. Verify formula Ruby syntax and deterministic assertions:
   ```bash
   ruby -c Formula/titan-statutory-cli.rb
   ruby -c Formula/scitt-time-anchor.rb
   python3 -m unittest discover -s tests -v
   ```
3. Verify upstream digests independently against PyPI (`scitt-time-anchor==2.0.0`) and npm (`@titan-capital-forensics/statutory-cli@0.2.1`).
