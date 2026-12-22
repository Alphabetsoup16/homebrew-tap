# Homebrew tap

## Umbra

Build Umbra for Apple Silicon Macs from its checksummed source archive. Homebrew supplies Rust for the build. Review the formula before granting trust if prompted.

```sh
brew install Alphabetsoup16/tap/umbra
"$(brew --prefix umbra)/bin/umbra" --version
```

To upgrade an existing Homebrew installation, run `brew update` followed by `brew upgrade Alphabetsoup16/tap/umbra`. Upgrades preserve your Predict setting.

Installation leaves agent settings unchanged. Source context is opt-in per managed project and can send code to your agent provider. Run `/opt/homebrew/opt/umbra/bin/umbra setup` to preview account-wide hooks. From a trusted Git checkout, run `/opt/homebrew/opt/umbra/bin/umbra setup --apply` to connect and choose managed mode for this project and linked worktrees. Press Enter to keep advisory mode. Changing mode clears test approvals. Read the [privacy guide](https://github.com/Alphabetsoup16/umbra/blob/main/docs/privacy.md) before connecting. Disconnect with `setup --remove` and review before adding `--apply` or uninstalling. History and grants remain local.

## VectorCompiler (`manifold`)

Install verified `manifold` (MCP server + CLI) and `vectorc` binaries:

```bash
brew tap Alphabetsoup16/tap
brew install Alphabetsoup16/tap/manifold
```

Or in one command:

```bash
brew install Alphabetsoup16/tap/manifold
```

Upstream repository: https://github.com/Alphabetsoup16/VectorComplier
