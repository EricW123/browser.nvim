local M = {}

---@class BrowserConfig
---@field search BrowserSearchConfig
---@field fetch BrowserFetchConfig
---@field picker string
---@field keymaps BrowserKeymaps

---@class BrowserSearchConfig
---@field engine string  firecrawl|serper|tavily|exa|brave
---@field api_key string
---@field limit number

---@class BrowserFetchConfig
---@field engine string  jina|firecrawl
---@field api_key string

---@class BrowserKeymaps
---@field search string

local defaults = {
  search = {
    engine = "firecrawl",
    api_key = "",
    limit = 10,
  },
  fetch = {
    engine = "jina",
    api_key = "",
  },
  picker = "auto",
  keymaps = {
    search = "<leader>is",
  },
}

---@type BrowserConfig
M.config = vim.deepcopy(defaults)

---@param opts BrowserConfig?
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", defaults, opts or {})
end

---@param query string
function M.search(query)
  query = vim.trim(query or "")
  if query == "" then
    vim.notify("browser.nvim: search query cannot be empty", vim.log.levels.ERROR)
    return
  end

  local search = require("browser.search")
  local picker = require("browser.picker")
  local buffer = require("browser.buffer")
  local fetch = require("browser.fetch")

  vim.notify('Searching for "' .. query .. '"...', vim.log.levels.INFO)

  search.search(query, M.config.search, function(results, err)
    if err then
      vim.notify("browser.nvim search error: " .. err, vim.log.levels.ERROR)
      return
    end
    if not results or #results == 0 then
      vim.notify('No results found for "' .. query .. '"', vim.log.levels.WARN)
      return
    end

    picker.open(results, {
      title = 'Browser: "' .. query .. '"',
      on_select = function(item)
        vim.notify("Loading " .. item.url .. "...", vim.log.levels.INFO)
        fetch.fetch(item.url, M.config.fetch, function(page, fetch_err)
          if fetch_err then
            vim.notify("browser.nvim fetch error: " .. fetch_err, vim.log.levels.ERROR)
            return
          end
          -- Use item title from search results if fetch didn't return one
          if (not page.title or page.title == item.url) and item.title then
            page.title = item.title
          end
          buffer.open(page, M.config.fetch, nil)
        end)
      end,
    }, M.config)
  end)
end

---@param url string
function M.open(url)
  url = vim.trim(url or "")
  if url == "" then
    vim.notify("browser.nvim: URL cannot be empty", vim.log.levels.ERROR)
    return
  end

  local fetch = require("browser.fetch")
  local buffer = require("browser.buffer")

  vim.notify("Loading " .. url .. "...", vim.log.levels.INFO)
  fetch.fetch(url, M.config.fetch, function(page, err)
    if err then
      vim.notify("browser.nvim fetch error: " .. err, vim.log.levels.ERROR)
      return
    end
    buffer.open(page, M.config.fetch, nil)
  end)
end

return M
