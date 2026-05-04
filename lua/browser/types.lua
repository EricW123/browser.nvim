---@meta browser

---@class BrowserConfig
---@field search BrowserSearchConfig
---@field fetch BrowserFetchConfig
---@field picker "auto"|"snacks"|"telescope"
---@field keymaps BrowserKeymaps

---@class BrowserSearchConfig
---@field engine "firecrawl"|"serper"|"tavily"|"exa"|"brave"
---@field api_key string
---@field limit? number  number of results to return (default: 10)
---@field search_depth? "basic"|"advanced"|"fast"|"ultra-fast"  tavily: quality vs. latency tradeoff (default: "basic")
---@field topic? "general"|"news"  tavily: search category (default: "general")
---@field time_range? "day"|"week"|"month"|"year"  tavily: filter results by publish date
---@field start_date? string  tavily: return results published after this date (YYYY-MM-DD)
---@field end_date? string  tavily: return results published before this date (YYYY-MM-DD)
---@field include_answer? boolean|"basic"|"advanced"  tavily: include an LLM-generated answer
---@field include_domains? string[]  tavily: restrict results to these domains
---@field exclude_domains? string[]  tavily: exclude these domains from results
---@field country? string  tavily: boost results from a specific country, e.g. "us" (general topic only)
---@field chunks_per_source? number  tavily: max content snippets per source, 1-3 (advanced depth only)
---@field auto_parameters? boolean  tavily: auto-configure search params based on query intent

---@class BrowserFetchConfig
---@field engine "jina"|"firecrawl"
---@field api_key string

---@class BrowserKeymaps
---@field search string

---@class BrowserSearchResult
---@field title string
---@field url string
---@field description string
---@field content string

---@class BrowserPage
---@field title string
---@field url string
---@field content string
