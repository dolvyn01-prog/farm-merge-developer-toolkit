# Farm Merge Developer Toolkit

Reusable Luau utilities and examples for Roblox game developers.

> Status: Initial public project scaffold. This repository is a standalone toolkit;
> it is not a copy of the private Farm Merge: Animal Empire game source.

## Features

- Tier progression helpers
- Three-of-a-kind merge validation
- Config validation for data-driven game entities
- Compact number formatting
- Small dependency-free test suite

## Requirements

- Roblox Studio or a Luau runtime
- Basic familiarity with ModuleScripts and Luau

## Project layout

farm-merge-developer-toolkit/
├── src/
│   ├── TierUtils.luau
│   ├── MergeUtils.luau
│   ├── ConfigValidator.luau
│   └── NumberFormat.luau
├── tests/
│   └── run.luau
├── examples/
│   └── BasicUsage.luau
├── LICENSE
├── CONTRIBUTING.md
└── README.md

## Use in Roblox Studio

Copy the modules from `src/` into ModuleScripts. Require the modules from your
scripts and pass your own configuration values. No game-specific prices,
earnings, assets, or player data are included.
## Examples

The `examples/` folder contains practical examples demonstrating how to use the toolkit modules.

### Basic usage

The [BasicUsage.luau](examples/BasicUsage.luau) example demonstrates:

- Getting the next tier.
- Checking whether three matching animals can merge.
- Validating an animal configuration.
- Formatting large numbers.

Run the example using the Luau CLI:

```bash
luau examples/BasicUsage.luau
```

Expected output:

```text
Next tier: Silver
Can merge: true
Configuration valid: true
Formatted price: 1.5M
```

## Run tests

The test file is a lightweight Luau script. Run it in a Luau environment that
supports `require` paths, or adapt the module imports to your test runner.

## Design principles

- Keep game balance values in your own configuration, not inside utility code.
- Validate configuration before using it in gameplay systems.
- Keep merge rules explicit and testable.
- Prefer small modules with clear inputs and outputs.

## Roadmap

- Add Roblox TestEZ-compatible tests.
- Add examples for server-authoritative merge handling.
- Add typed configuration examples.
- Document integration patterns for ModuleScripts.

## Contributions

See [CONTRIBUTING.md](CONTRIBUTING.md). Issues and pull requests are welcome.
