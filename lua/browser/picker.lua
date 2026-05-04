local M = {}

---@param text string
---@return string[]
local function split_lines(text)
  text = (text or ""):gsub("\\n", "\n"):gsub("\r\n", "\n"):gsub("\r", "\n")
  -- ## and deeper headings: inject wherever they appear inline
  text = text:gsub("([^\n])%s*(##+ )", "%1\n%2")
  -- # level-1 headings: only after a sentence ending (avoids URLs, code, etc.)
  text = text:gsub("([%.%?%!])%s+(# %u)", "%1\n%2")
  -- * list items: only after ) or . (avoids *italic* false positives)
  text = text:gsub("([%.%)])%s+%* ", "%1\n* ")
  return vim.split(text, "\n", { plain = true })
end

---@param items BrowserSearchResult[]
---@param opts {title: string, on_select: fun(item: BrowserSearchResult)}
---@return boolean
local function try_snacks(items, opts)
  local ok, snacks = pcall(require, "snacks")
  if not ok or not snacks.picker then
    return false
  end


  local picker_items = {}
  for _, item in ipairs(items) do
    table.insert(picker_items, vim.tbl_extend("force", item, {
      text = (item.title or "") .. "  " .. (item.url or ""),
    }))
  end

  snacks.picker.pick({
    title = opts.title or "Browser",
    items = picker_items,
    format = function(item, _picker)
      return {
        { item.title or "", "Normal" },
        { "  " .. (item.url or ""), "Comment" },
      }
    end,
    preview = function(ctx)
      local content = ctx.item.description or ctx.item.content or ""
      local lines = split_lines(content)
      vim.bo[ctx.buf].modifiable = true
      vim.api.nvim_buf_set_lines(ctx.buf, 0, -1, false, lines)
      vim.bo[ctx.buf].modifiable = false
      vim.bo[ctx.buf].filetype = "markdown"
      for _, win in ipairs(vim.fn.win_findbuf(ctx.buf)) do
        vim.wo[win].wrap = true
      end
    end,
    confirm = function(picker, item)
      picker:close()
      if opts.on_select and item then
        opts.on_select(item)
      end
    end,
  })

  return true
end

---@param items BrowserSearchResult[]
---@param opts {title: string, on_select: fun(item: BrowserSearchResult)}
---@return boolean
local function try_telescope(items, opts)
  local ok_p, pickers = pcall(require, "telescope.pickers")
  local ok_f, finders = pcall(require, "telescope.finders")
  local ok_c, conf = pcall(require, "telescope.config")
  local ok_a, actions = pcall(require, "telescope.actions")
  local ok_s, action_state = pcall(require, "telescope.actions.state")
  local ok_pv, previewers = pcall(require, "telescope.previewers")

  if not (ok_p and ok_f and ok_c and ok_a and ok_s and ok_pv) then
    return false
  end

  pickers
    .new({}, {
      prompt_title = opts.title or "Browser",
      finder = finders.new_table({
        results = items,
        entry_maker = function(item)
          return {
            value = item,
            display = (item.title or "") .. "  " .. (item.url or ""),
            ordinal = (item.title or "") .. " " .. (item.url or "") .. " " .. (item.description or ""),
          }
        end,
      }),
      sorter = conf.values.generic_sorter({}),
      previewer = previewers.new_buffer_previewer({
        title = "Preview",
        define_preview = function(self, entry)
          local content = entry.value.description or entry.value.content or ""
          vim.api.nvim_buf_set_lines(self.state.bufnr, 0, -1, false, split_lines(content))
          vim.bo[self.state.bufnr].filetype = "markdown"
          if self.state.winid and vim.api.nvim_win_is_valid(self.state.winid) then
            vim.wo[self.state.winid].wrap = true
          end
        end,
      }),
      attach_mappings = function(prompt_bufnr)
        actions.select_default:replace(function()
          local selection = action_state.get_selected_entry()
          actions.close(prompt_bufnr)
          if opts.on_select and selection then
            opts.on_select(selection.value)
          end
        end)
        return true
      end,
    })
    :find()

  return true
end

---@param items BrowserSearchResult[]
---@param opts {title: string, on_select: fun(item: BrowserSearchResult)}
local function use_vim_select(items, opts)
  local choices = vim.tbl_map(function(item)
    return (item.title or item.url or "Unknown") .. "  " .. (item.url or "")
  end, items)

  vim.ui.select(choices, { prompt = opts.title or "Browser Search" }, function(_, idx)
    if idx and opts.on_select then
      opts.on_select(items[idx])
    end
  end)
end

---@param items BrowserSearchResult[]
---@param opts {title: string, on_select: fun(item: BrowserSearchResult)}
---@param config table
function M.open(items, opts, config)
  local picker = (config and config.picker) or "auto"

  if picker == "snacks" then
    try_snacks(items, opts)
    return
  end

  if picker == "telescope" then
    try_telescope(items, opts)
    return
  end

  -- auto: snacks → telescope → vim.ui.select
  if try_snacks(items, opts) then
    return
  end
  if try_telescope(items, opts) then
    return
  end
  use_vim_select(items, opts)
end

return M
