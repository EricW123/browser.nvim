local M = {}

local function url_encode(s)
  return s:gsub("[^%w%-%.%_%~]", function(c)
    return string.format("%%%02X", c:byte())
  end)
end

M.url_encode = url_encode

---@param method string
---@param url string
---@param opts {headers?: table, body?: string}
---@param callback fun(data: table|nil, err: string|nil)
function M.request(method, url, opts, callback)
  local args = { "curl", "-s", "-X", method, "--max-time", "30" }

  for k, v in pairs(opts.headers or {}) do
    vim.list_extend(args, { "-H", k .. ": " .. v })
  end

  if opts.body then
    vim.list_extend(args, { "-H", "Content-Type: application/json", "-d", opts.body })
  end

  table.insert(args, url)

  vim.system(args, { text = true }, function(result)
    vim.schedule(function()
      if result.code ~= 0 then
        callback(nil, "curl error (code " .. result.code .. "): " .. (result.stderr or ""))
        return
      end
      if not result.stdout or result.stdout == "" then
        callback(nil, "Empty response from " .. url)
        return
      end
      local ok, data = pcall(vim.json.decode, result.stdout)
      if not ok then
        callback(nil, "JSON parse error: " .. tostring(data))
        return
      end
      callback(data, nil)
    end)
  end)
end

---@param url string
---@param opts {headers?: table}
---@param callback fun(data: table|nil, err: string|nil)
function M.get(url, opts, callback)
  M.request("GET", url, opts or {}, callback)
end

---@param url string
---@param opts {headers?: table, body?: string}
---@param callback fun(data: table|nil, err: string|nil)
function M.post(url, opts, callback)
  M.request("POST", url, opts or {}, callback)
end

---@param url string
---@param opts {headers?: table}
---@param callback fun(text: string|nil, err: string|nil)
function M.get_text(url, opts, callback)
  local args = { "curl", "-s", "-L", "--max-time", "30" }

  for k, v in pairs(opts.headers or {}) do
    vim.list_extend(args, { "-H", k .. ": " .. v })
  end

  table.insert(args, url)

  vim.system(args, { text = true }, function(result)
    vim.schedule(function()
      if result.code ~= 0 then
        callback(nil, "curl error: " .. (result.stderr or ""))
        return
      end
      callback(result.stdout or "", nil)
    end)
  end)
end

return M
