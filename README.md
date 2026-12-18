# SHE BASH Homebrew tap

```bash
brew tap shebashio/tap
brew trust --formula shebashio/tap/sbx   # Homebrew loads only trusted tap formulae
brew install shebashio/tap/sbx
```

| Formula | What |
|---|---|
| `sbx` | [SHE BASH Sandbox](https://github.com/shebashio/sandbox): run coding agents in microVMs on macOS (Apple Silicon, macOS 14+) |

Formulae here are copied from each release of their project, whose release
files carry GitHub artifact attestations. Check one with
`gh attestation verify <file> --repo shebashio/sandbox`.
