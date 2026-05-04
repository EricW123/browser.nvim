# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
make test          # Run all tests (headless Neovim + Plenary/Busted)
stylua lua         # Format Lua code (enforced in CI)
stylua --check lua # Check formatting without modifying files
```

To run a single test file:
```bash
nvim --headless --noplugin -u tests/minimal_init.lua -c "PlenaryBustedFile tests/plugin_name/plugin_name_spec.lua"
```

## Architecture

This is a Neovim plugin following the standard three-layer structure:

- **`lua/<plugin>.lua`** — Public API and configuration. Exposes `setup()` (merges user config with defaults) and the plugin's top-level functions. This is the entry point for `require("plugin_name")`.
- **`lua/<plugin>/`** — Business logic modules, one file per concern. Imported by the main module.
- **`plugin/<plugin>.lua`** — Neovim integration layer. Runs at startup to register user commands, keymaps, and autocommands. Calls into `lua/` but contains no logic itself.
- **`tests/`** — Mirrors the `lua/` directory structure. Uses Plenary's Busted runner. `tests/minimal_init.lua` bootstraps the test environment by cloning Plenary to `/tmp/plenary.nvim`.

## CI/CD

- **Push/PR**: Stylua lint check + tests on Linux/macOS across Neovim stable/nightly.
- **Main branch push**: Vimdocs auto-generated from `README.md` via panvimdoc into `doc/`.
- **Version tag (`v*`)**: Publishes to LuaRocks (requires `LUAROCKS_API_KEY` secret).

## Code Style

Configured in `.stylua.toml`: 120-column width, 2-space indent, Unix line endings, double-quoted strings.
