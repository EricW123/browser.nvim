local http = require("browser.http")
local M = {}

---@class BrowserPage
---@field title string
---@field url string
---@field content string

---@param url string
---@param config table
---@param callback fun(page: BrowserPage|nil, err: string|nil)
local function jina_fetch(url, config, callback)
  local jina_url = "https://r.jina.ai/" .. url
  local headers = {
    ["Accept"] = "application/json",
    ["X-Return-Format"] = "markdown",
    ["X-No-Cache"] = "true",
  }
  if config.api_key and config.api_key ~= "" then
    headers["Authorization"] = "Bearer " .. config.api_key
  end

  http.get(jina_url, { headers = headers }, function(data, err)
    if err then
      callback(nil, err)
      return
    end
    if data.code and data.code ~= 200 then
      callback(nil, "Jina error " .. tostring(data.code) .. ": " .. (data.message or ""))
      return
    end
    local page_data = data.data or data
    callback({
      title = page_data.title or url,
      url = url,
      content = page_data.content or page_data.text or "",
    }, nil)
  end)
end

---@param url string
---@param config table
---@param callback fun(page: BrowserPage|nil, err: string|nil)
local function firecrawl_fetch(url, config, callback)
  http.post("https://api.firecrawl.dev/v1/scrape", {
    headers = { ["Authorization"] = "Bearer " .. (config.api_key or "") },
    body = vim.json.encode({ url = url, formats = { "markdown" } }),
  }, function(data, err)
    if err then
      callback(nil, err)
      return
    end
    if not data.success then
      callback(nil, "Firecrawl scrape failed: " .. (data.error or "unknown error"))
      return
    end
    local page = data.data or {}
    callback({
      title = (page.metadata and page.metadata.title) or page.title or url,
      url = url,
      content = page.markdown or "",
    }, nil)
  end)
end

local fetchers = {
  jina = jina_fetch,
  firecrawl = firecrawl_fetch,
}

---@param url string
---@param config table
---@param callback fun(page: BrowserPage|nil, err: string|nil)
function M.fetch(url, config, callback)
  local engine = config.engine or "jina"
  local fn = fetchers[engine]
  if not fn then
    callback(nil, "Unknown fetch engine: " .. tostring(engine) .. ". Valid: jina, firecrawl")
    return
  end
  fn(url, config, callback)
end

return M
