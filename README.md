# TITAN Capital Forensics LLC — Official Homebrew Tap

[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18214/badge)](https://www.bestpractices.dev/en/projects/18214)

Official Homebrew formulas for zero-dependency open-source statutory verification and IETF SCITT command-line tools maintained by **TITAN Capital Forensics LLC** (Albuquerque, New Mexico, USA).

## Install

```bash
brew tap titan-capital-forensics/tap
```

### 1. TITAN Statutory CLI (`@titan-capital-forensics/statutory-cli` v0.2.1)

Zero-dependency Node.js CLI for deterministic statutory applicability checks across US, EU, and UAE regimes (EU CBAM, EUDR, IRS 179D, CBP duty drawback, GDPR/NIS2, UAE QFZP).

```bash
brew install titan-capital-forensics/tap/titan-statutory-cli
titan-statutory --help
```

### 2. IETF SCITT Time-Anchor Verifier (`scitt-time-anchor` v2.0.0)

Clean-room zero-dependency Python verifier for `draft-fassbender-scitt-time-anchor-08` and strict consensus profiles.

```bash
brew install titan-capital-forensics/tap/scitt-time-anchor
scitt-time-anchor --help
```

## Provenance & Official Channels

- **GitHub Organization (Verified):** https://github.com/titan-capital-forensics
- **YouTube Architectural Walkthroughs:** https://www.youtube.com/@TitanCapitalForensics
- **PyPI (`titan-statutory-mcp-gate` & `scitt-time-anchor`):** https://pypi.org/project/titan-statutory-mcp-gate/
- **npm (`@titan-capital-forensics/statutory-cli`):** https://www.npmjs.com/package/@titan-capital-forensics/statutory-cli
- **OpenSSF Best Practices (`#17188`):** https://www.bestpractices.dev/en/projects/17188
- **Official Website:** https://titancapitalforensics.com
