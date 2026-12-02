# iyowei/homebrew-tap

Official Homebrew tap for CLI tools published from [https://github.com/iyowei/clis](https://github.com/iyowei/clis).

## Quick Install

```shell
brew tap iyowei/tap
brew install iyowei/tap/codd
brew install iyowei/tap/fan
brew install iyowei/tap/sweep
```

## Available Formulas

| Formula | Version | Platforms | Description |
| --- | --- | --- | --- |
| `codd` | `1.6.3` | macOS / Linux | Template-driven MongoDB 9.0 provisioning generator for Podman and Helm |
| `fan` | `1.9.0` | macOS | Inspect and control Mac fan speeds via AppleSMC IOKit |
| `sweep` | `1.0.2` | macOS / Linux | Multi-toolchain workspace cleaner with safe trash support |

## Upgrade

```shell
brew update
brew upgrade iyowei/tap/codd iyowei/tap/fan iyowei/tap/sweep
```

Each installed CLI also auto-detects its Homebrew Cellar origin when running `<cli> update`.
