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
nvim --headless --noplugin -u tests/minimal_init.lua -c "PlenaryBustedFile tests/browser/browser_spec.lua"
```

## Architecture

browser.nvim is a Neovim plugin that browses the web inside Neovim by converting pages to Markdown via search/scrape APIs.

### Layer structure

- **`plugin/browser.lua`** — Neovim entry point. Registers `:BrowserSearch`, `:BrowserOpen`, `:Browser`, and `<leader>is`. Contains no business logic.
- **`lua/browser.lua`** — Public API: `setup(opts)`, `search(query)`, `open(url)`. Owns the merged config and orchestrates the search → pick → fetch → buffer flow.
- **`lua/browser/search.lua`** — Search engine adapters (firecrawl, serper, tavily, exa, brave). All return `{ title, url, description, content }[]` via callback.
- **`lua/browser/fetch.lua`** — URL-to-Markdown scrapers (jina, firecrawl). Returns `{ title, url, content }` via callback.
- **`lua/browser/picker.lua`** — Picker UI abstraction. Auto-detects Snacks → Telescope → `vim.ui.select`. Shows title/URL in list and Markdown content in preview pane.
- **`lua/browser/buffer.lua`** — Creates `nofile` Markdown buffers from pages. Sets up `<CR>` (split) and `gf` (vsplit) keymaps for following links.
- **`lua/browser/http.lua`** — Async HTTP via `vim.system` + `curl`. All calls are non-blocking with a `callback(data, err)` pattern.

### Data flow

```
:BrowserSearch <query>
  → search.search() → HTTP → normalize to []BrowserSearchResult
  → picker.open() → user selects
  → fetch.fetch() → HTTP → BrowserPage
  → buffer.open() → nofile markdown buffer with link-following keymaps
```

### Config

```lua
require("browser").setup({
  search = { engine = "firecrawl", api_key = "...", limit = 10 },
  fetch  = { engine = "jina",      api_key = "..." },
  picker = "auto",  -- "auto" | "snacks" | "telescope"
  keymaps = { search = "<leader>is" },
})
```

Search engines: `firecrawl`, `serper`, `tavily`, `exa`, `brave`  
Fetch engines: `jina`, `firecrawl`

## CI/CD

- **Push/PR**: Stylua lint check + tests on Linux/macOS across Neovim stable/nightly.
- **Main branch push**: Vimdocs auto-generated from `README.md` via panvimdoc into `doc/`.
- **Version tag (`v*`)**: Publishes to LuaRocks (requires `LUAROCKS_API_KEY` secret).

## Code Style

Configured in `.stylua.toml`: 120-column width, 2-space indent, Unix line endings, double-quoted strings.
