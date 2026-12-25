# homebrew-tap

Official Homebrew tap for [SiluPanda](https://github.com/SiluPanda) CLI tools and desktop runtimes.

## Install

Tap once:

```bash
brew tap SiluPanda/tap
```

Or install any package directly:

```bash
# Git-diff AST gate catching coding-agent test tampering (macOS & Linux)
brew install SiluPanda/tap/testguard

# Non-destructive escape & secret-leak probes for coding-agent sandboxes (macOS & Linux)
brew install SiluPanda/tap/cagecheck

# Local prompt-cache miss profiler & prefix-diff proxy for coding agents (macOS & Linux)
brew install SiluPanda/tap/cacheburn

# Zero-GPU HF/GGUF chat-template doctor & local LLM conformance probe (macOS & Linux)
brew install SiluPanda/tap/servecheck

# Local Rust computer-use agent runtime (macOS Apple Silicon, macOS 14+)
brew install --cask SiluPanda/tap/deskmage
```

## Packages

| Package | Type | Platforms | Source Repo |
|---|---|---|---|
| `testguard` | Formula | macOS (arm64/amd64), Linux (arm64/amd64) | [SiluPanda/testguard](https://github.com/SiluPanda/testguard) |
| `cagecheck` | Formula | macOS (arm64/amd64), Linux (arm64/amd64) | [SiluPanda/cagecheck](https://github.com/SiluPanda/cagecheck) |
| `cacheburn` | Formula | macOS (arm64/amd64), Linux (arm64/amd64) | [SiluPanda/cacheburn](https://github.com/SiluPanda/cacheburn) |
| `servecheck` | Formula | macOS (arm64/amd64), Linux (arm64/amd64) | [SiluPanda/servecheck](https://github.com/SiluPanda/servecheck) |
| `deskmage` | Cask | macOS (Apple Silicon, Sonoma 14+) | [SiluPanda/deskmage](https://github.com/SiluPanda/deskmage) |

## Maintainer: Updating Releases

After publishing a new GitHub Release (e.g., `v0.2.0`), update hashes directly from release `checksums.txt` / `SHA256SUMS`:

```bash
./scripts/bump-formula.sh testguard v0.2.0
./scripts/bump-formula.sh cagecheck v0.2.0
./scripts/bump-formula.sh cacheburn v0.1.0
./scripts/bump-formula.sh servecheck v0.2.0
./scripts/bump-formula.sh deskmage v0.2.0
```
