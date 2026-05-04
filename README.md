# browser.nvim

Browse the web inside Neovim. Search the web and read pages as Markdown — without leaving your editor.

## How it works

1. `:BrowserSearch <query>` sends your query to a search API
2. Results appear in a picker (Snacks / Telescope / `vim.ui.select`) with a Markdown preview
3. Selecting a result fetches the full page via a scraping API and opens it in a Markdown buffer
4. Follow links in the buffer with `<CR>` (split) or `gf` (vsplit)

All HTTP is done async via `curl` — Neovim never blocks.

## Requirements

- Neovim ≥ 0.10
- `curl` on `$PATH`
- At least one search API key and one fetch API key (see [Engines](#engines))

## Installation

### lazy.nvim

```lua
{
  "professionalgriefer/browser.nvim",
  keys = {
    { "<leader>is", desc = "Browser: search the web" },
  },
  ---@type BrowserConfig
  opts = {
    search = {
      engine = "tavily",
      api_key = "tvly-...",
    },
    fetch = {
      engine = "firecrawl",
      api_key = "",
    },
  },
}
```

Add `---@type BrowserConfig` above `opts` for autocomplete (requires [lazydev.nvim](https://github.com/folke/lazydev.nvim)).

## Configuration

```lua
require("browser").setup({
  search = {
    engine  = "firecrawl",  -- see Search Engines below
    api_key = "",
    limit   = 10,           -- max results
  },
  fetch = {
    engine  = "jina",       -- see Fetch Engines below
    api_key = "",
  },
  picker = "auto",          -- "auto" | "snacks" | "telescope"
  keymaps = {
    search = "<leader>is",
  },
})
```

## Engines

### Search engines

| Engine      | Key required | Notes                          |
| ----------- | ------------ | ------------------------------ |
| `tavily`    | Yes          | Has Config options (see below) |
| `firecrawl` | Yes          | Also usable as a fetch engine  |
| `serper`    | Yes          | Google results via Serper      |
| `exa`       | Yes          | Neural search                  |
| `brave`     | Yes          | Brave Search API               |

### Fetch engines

| Engine      | Key required | Notes                             |
| ----------- | ------------ | --------------------------------- |
| `jina`      | No           | Free tier available; best default |
| `firecrawl` | Yes          | Same key as search                |

### Tavily-specific options

```lua
search = {
  engine = "tavily",
  api_key = "tvly-...",
  search_depth    = "basic",    -- "basic" | "advanced" | "fast" | "ultra-fast"
  topic           = "general",  -- "general" | "news"
  time_range      = nil,        -- "day" | "week" | "month" | "year"
  start_date      = nil,        -- "YYYY-MM-DD"
  end_date        = nil,        -- "YYYY-MM-DD"
  include_answer  = false,      -- true | false | "basic" | "advanced"
  include_domains = {},         -- e.g. { "github.com", "neovim.io" }
  exclude_domains = {},
  country         = nil,        -- e.g. "us"
  chunks_per_source = 3,        -- 1-3, advanced depth only
  auto_parameters = false,
}
```

## Commands and keymaps

| Command / keymap         | Action                          |
| ------------------------ | ------------------------------- |
| `:BrowserSearch <query>` | Search and open picker          |
| `:BrowserOpen <url>`     | Open a URL directly in a buffer |
| `<leader>is`             | Prompt for a search query       |

**In browser buffers:**

| Key    | Action                                      |
| ------ | ------------------------------------------- |
| `<CR>` | Follow link under cursor (horizontal split) |
| `gf`   | Follow link under cursor (vertical split)   |

## License

MIT
