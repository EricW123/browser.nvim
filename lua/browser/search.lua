local http = require("browser.http")
local M = {}


---@param query string
---@param config table
---@param callback fun(results: BrowserSearchResult[]|nil, err: string|nil)
local function firecrawl_search(query, config, callback)
  local body = vim.json.encode({
    query = query,
    limit = config.limit or 10,
    scrapeOptions = {
      formats = { "markdown" },
    },
  })

  http.post("https://api.firecrawl.dev/v1/search", {
    headers = { ["Authorization"] = "Bearer " .. (config.api_key or "") },
    body = body,
  }, function(data, err)
    if err then
      callback(nil, err)
      return
    end
    if not data.success then
      callback(nil, "Firecrawl search failed: " .. (data.error or "unknown error"))
      return
    end
    local results = {}
    for _, item in ipairs(data.data or {}) do
      table.insert(results, {
        title = item.title or item.url,
        url = item.url,
        description = item.description or "",
        content = item.markdown or item.description or "",
      })
    end
    callback(results, nil)
  end)
end

---@param query string
---@param config table
---@param callback fun(results: BrowserSearchResult[]|nil, err: string|nil)
local function serper_search(query, config, callback)
  http.post("https://google.serper.dev/search", {
    headers = { ["X-API-KEY"] = config.api_key or "" },
    body = vim.json.encode({ q = query, num = config.limit or 10 }),
  }, function(data, err)
    if err then
      callback(nil, err)
      return
    end
    local results = {}
    for _, item in ipairs(data.organic or {}) do
      table.insert(results, {
        title = item.title or item.link,
        url = item.link,
        description = item.snippet or "",
        content = item.snippet or "",
      })
    end
    callback(results, nil)
  end)
end

---@param query string
---@param config table
---@param callback fun(results: BrowserSearchResult[]|nil, err: string|nil)
local function tavily_search(query, config, callback)
  local body = {
    api_key = config.api_key or "",
    query = query,
    max_results = config.limit or 10,
    include_raw_content = "markdown",
  }

  if config.search_depth then body.search_depth = config.search_depth end
  if config.topic then body.topic = config.topic end
  if config.time_range then body.time_range = config.time_range end
  if config.start_date then body.start_date = config.start_date end
  if config.end_date then body.end_date = config.end_date end
  if config.include_answer ~= nil then body.include_answer = config.include_answer end
  if config.include_domains and #config.include_domains > 0 then body.include_domains = config.include_domains end
  if config.exclude_domains and #config.exclude_domains > 0 then body.exclude_domains = config.exclude_domains end
  if config.country then body.country = config.country end
  if config.chunks_per_source then body.chunks_per_source = config.chunks_per_source end
  if config.auto_parameters ~= nil then body.auto_parameters = config.auto_parameters end

  http.post("https://api.tavily.com/search", {
    headers = {},
    body = vim.json.encode(body),
  }, function(data, err)
    if err then
      callback(nil, err)
      return
    end
    local results = {}
    for _, item in ipairs(data.results or {}) do
      -- raw_content is full structured markdown; content is a flat NLP summary
      local body = item.raw_content or item.content or ""
      table.insert(results, {
        title = item.title or item.url,
        url = item.url,
        description = item.content or "",
        content = body,
      })
    end
    callback(results, nil)
  end)
end

---@param query string
---@param config table
---@param callback fun(results: BrowserSearchResult[]|nil, err: string|nil)
local function exa_search(query, config, callback)
  http.post("https://api.exa.ai/search", {
    headers = { ["x-api-key"] = config.api_key or "" },
    body = vim.json.encode({
      query = query,
      numResults = config.limit or 10,
      contents = { text = { maxCharacters = 2000 } },
    }),
  }, function(data, err)
    if err then
      callback(nil, err)
      return
    end
    local results = {}
    for _, item in ipairs(data.results or {}) do
      local text = (item.contents and item.contents.text) or item.text or ""
      table.insert(results, {
        title = item.title or item.url,
        url = item.url,
        description = text,
        content = text,
      })
    end
    callback(results, nil)
  end)
end

---@param query string
---@param config table
---@param callback fun(results: BrowserSearchResult[]|nil, err: string|nil)
local function brave_search(query, config, callback)
  local url = "https://api.search.brave.com/res/v1/web/search?q=" .. http.url_encode(query)

  http.get(url, {
    headers = {
      ["Accept"] = "application/json",
      ["Accept-Encoding"] = "identity",
      ["X-Subscription-Token"] = config.api_key or "",
    },
  }, function(data, err)
    if err then
      callback(nil, err)
      return
    end
    local results = {}
    for _, item in ipairs((data.web or {}).results or {}) do
      table.insert(results, {
        title = item.title or item.url,
        url = item.url,
        description = item.description or "",
        content = item.description or "",
      })
    end
    callback(results, nil)
  end)
end

local engines = {
  firecrawl = firecrawl_search,
  serper = serper_search,
  tavily = tavily_search,
  exa = exa_search,
  brave = brave_search,
}

---@param query string
---@param config table
---@param callback fun(results: BrowserSearchResult[]|nil, err: string|nil)
function M.search(query, config, callback)
  local engine = config.engine or "firecrawl"
  local fn = engines[engine]
  if not fn then
    callback(nil, "Unknown search engine: " .. tostring(engine) .. ". Valid: firecrawl, serper, tavily, exa, brave")
    return
  end
  fn(query, config, callback)
end

return M
