local browser = require("browser")


vim.api.nvim_create_user_command("BrowserSearch", function(opts)
  browser.search(opts.args)
end, {
  nargs = "+",
  desc = "Search the web and display results in a picker",
})

vim.api.nvim_create_user_command("BrowserOpen", function(opts)
  browser.open(opts.args)
end, {
  nargs = 1,
  desc = "Open a URL in a browser buffer",
})

-- Legacy :browser search <query> style
vim.api.nvim_create_user_command("Browser", function(opts)
  local args = vim.split(opts.args, "%s+", { trimempty = true })
  if args[1] == "search" then
    table.remove(args, 1)
    browser.search(table.concat(args, " "))
  elseif args[1] == "open" then
    table.remove(args, 1)
    browser.open(args[1])
  else
    vim.notify("Usage: :browser search <query> | :browser open <url>", vim.log.levels.ERROR)
  end
end, {
  nargs = "+",
  desc = "browser.nvim: search <query> or open <url>",
})

vim.keymap.set("n", "<leader>is", function()
  vim.ui.input({ prompt = "Search: " }, function(input)
    if input and input ~= "" then
      browser.search(input)
    end
  end)
end, { desc = "Browser: search the web" })
