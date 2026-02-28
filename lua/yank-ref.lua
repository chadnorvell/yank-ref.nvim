local function setup() end

-- Yank the file path and cursor line number, in normal mode
local function yank_ref_normal_mode()
  local root = vim.trim(vim.fn.system("git rev-parse --show-toplevel"))
  local filepath = vim.fn.expand("%:p")
  local prefix
  if vim.v.shell_error == 0 then
    prefix = "@" .. filepath:sub(#root + 2)
  else
    prefix = filepath
  end
  local text = prefix .. " line " .. vim.fn.line(".")
  vim.fn.setreg("+", text)
  vim.notify("Copied: " .. text)
end

-- Yank the file path and selected line numbers, in visual mode
local function yank_ref_visual_mode()
  local root = vim.trim(vim.fn.system("git rev-parse --show-toplevel"))
  local filepath = vim.fn.expand("%:p")
  local prefix
  if vim.v.shell_error == 0 then
    prefix = "@" .. filepath:sub(#root + 2)
  else
    prefix = filepath
  end

  -- If still in visual mode (e.g. <Cmd> mapping or which-key), read the selection
  -- directly. The '< and '> marks only update after leaving visual mode, so they'd
  -- contain the previous selection.
  local m = vim.api.nvim_get_mode().mode
  local line1, line2
  if m == "v" or m == "V" or m == "\22" then
    line1 = vim.fn.line("v")
    line2 = vim.fn.line(".")
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
  else
    line1 = vim.fn.line("'<")
    line2 = vim.fn.line("'>")
  end
  if line1 > line2 then
    line1, line2 = line2, line1
  end

  local ref
  if line1 == line2 then
    ref = prefix .. " line " .. line1
  else
    ref = prefix .. " lines " .. line1 .. "-" .. line2
  end

  vim.fn.setreg("+", ref)
  vim.notify("Copied: " .. ref)
end

return {
  setup = setup,
  yank_ref_normal_mode = yank_ref_normal_mode,
  yank_ref_visual_mode = yank_ref_visual_mode,
}
