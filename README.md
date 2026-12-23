# Homebrew tap

Install [bhead](https://github.com/iarmankhan/bhead) on Apple silicon (macOS 15 or newer) or Linux (x86-64 and ARM64).

```sh
brew install iarmankhan/tap/bhead
bhead --version
brew test iarmankhan/tap/bhead
```

The formula installs the prebuilt release for your architecture and verifies its SHA-256 checksum. The system `head` remains available.

## Developer tools in Blood

```sh
brew install iarmankhan/tap/sweep
sweep scan "$PWD"
```

[Sweep](https://github.com/iarmankhan/sweep) is available on Apple silicon (macOS 15+) and Linux x86-64/ARM64. Scans are read-only. Quarantine requires explicit confirmation with `--apply`. Review the project's safety notes first.

For a fresh development install, build Sweep from main with the pinned Blood compiler. The HEAD formula keeps its optional Mole-compatible aliases outside PATH. Some cleanup commands can move or permanently remove files. Start with a preview and read the [compatibility guide](https://github.com/iarmankhan/sweep/blob/main/docs/compatibility.md).

```sh
brew install --HEAD iarmankhan/tap/sweep
"$(brew --prefix iarmankhan/tap/sweep)/libexec/compat/mo" purge -n
```

On Apple silicon (macOS 15+) or Linux x86-64/ARM64, install [Loglens](https://github.com/iarmankhan/loglens) for grouping CI diagnostics and [Portwho](https://github.com/iarmankhan/portwho) for inspecting TCP listeners by Git worktree.

```sh
brew install iarmankhan/tap/loglens iarmankhan/tap/portwho
loglens --ci --max-bytes 8192 < build.log
portwho --here
```

Linux binaries target glibc on Ubuntu 24.04 or compatible systems. Portwho uses ss or lsof. Sweep requires git and lsof for move checks.
