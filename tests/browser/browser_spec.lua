local browser = require("browser")

describe("browser.nvim", function()
  describe("setup", function()
    it("uses defaults when called with no args", function()
      browser.setup()
      assert.equals("firecrawl", browser.config.search.engine)
      assert.equals("jina", browser.config.fetch.engine)
      assert.equals(10, browser.config.search.limit)
      assert.equals("auto", browser.config.picker)
    end)

    it("merges user config with defaults", function()
      browser.setup({
        search = { engine = "tavily", api_key = "test-key" },
        fetch = { engine = "firecrawl" },
      })
      assert.equals("tavily", browser.config.search.engine)
      assert.equals("test-key", browser.config.search.api_key)
      assert.equals("firecrawl", browser.config.fetch.engine)
      -- defaults preserved
      assert.equals(10, browser.config.search.limit)
      assert.equals("auto", browser.config.picker)
    end)

    it("preserves default keymaps when not overridden", function()
      browser.setup({ search = { engine = "exa" } })
      assert.equals("<leader>is", browser.config.keymaps.search)
    end)

    after_each(function()
      browser.setup()
    end)
  end)

  describe("buffer", function()
    local buffer = require("browser.buffer")

    it("opens a buffer with markdown filetype", function()
      local page = { title = "Test Page", url = "https://example.com", content = "# Hello\n\nWorld" }
      local bufnr = buffer.open(page, { engine = "jina", api_key = "" }, nil)

      assert.truthy(bufnr)
      assert.equals("markdown", vim.bo[bufnr].filetype)
      assert.equals("nofile", vim.bo[bufnr].buftype)

      local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
      assert.equals("# Hello", lines[1])
      assert.equals("", lines[2])
      assert.equals("World", lines[3])

      vim.api.nvim_buf_delete(bufnr, { force = true })
    end)

    it("stores url as buffer variable", function()
      local page = { title = "Test", url = "https://example.com", content = "" }
      local bufnr = buffer.open(page, { engine = "jina", api_key = "" }, nil)

      assert.equals("https://example.com", vim.b[bufnr].browser_url)
      vim.api.nvim_buf_delete(bufnr, { force = true })
    end)

    it("uses unique buffer names for pages with the same title", function()
      local page = { title = "Duplicate", url = "https://a.com", content = "" }
      local buf1 = buffer.open(page, { engine = "jina", api_key = "" }, nil)
      local buf2 = buffer.open(page, { engine = "jina", api_key = "" }, nil)

      assert.not_equals(vim.api.nvim_buf_get_name(buf1), vim.api.nvim_buf_get_name(buf2))

      vim.api.nvim_buf_delete(buf1, { force = true })
      vim.api.nvim_buf_delete(buf2, { force = true })
    end)
  end)

  describe("search module", function()
    local search = require("browser.search")

    it("errors for unknown engine", function()
      local got_err = nil
      search.search("test", { engine = "unknown_engine", api_key = "" }, function(_, err)
        got_err = err
      end)
      assert.truthy(got_err)
      assert.truthy(got_err:find("Unknown search engine"))
    end)
  end)

  describe("fetch module", function()
    local fetch = require("browser.fetch")

    it("errors for unknown engine", function()
      local got_err = nil
      fetch.fetch("https://example.com", { engine = "unknown_engine", api_key = "" }, function(_, err)
        got_err = err
      end)
      assert.truthy(got_err)
      assert.truthy(got_err:find("Unknown fetch engine"))
    end)
  end)

  describe("http module", function()
    local http = require("browser.http")

    it("url_encode encodes spaces and special characters", function()
      assert.equals("hello%20world", http.url_encode("hello world"))
      assert.equals("foo%26bar", http.url_encode("foo&bar"))
      assert.equals("a%2Bb", http.url_encode("a+b"))
    end)

    it("url_encode preserves unreserved characters", function()
      assert.equals("hello-world_test.lua~ok", http.url_encode("hello-world_test.lua~ok"))
    end)
  end)
end)
