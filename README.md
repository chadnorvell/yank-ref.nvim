# yank-ref.nvim

A neovim plugin that helps you pull out references to files and line numbers.

If you've used AI-powered IDEs like Cursor or Antigravity, you've seen how useful it can be to
select a range of lines from a file and "send them" to the chat to provide more precise context.
This works just as well in CLI tools like Claude Code and Gemini CLI, you just need a quick way
to grab those references.

The command in this plugin do just that. It grabs the current file path (relative to the repo
root in a git repo, or absolute if not), plus the line number your cursor is on (or range of
line numbers if you're in visual mode), and yanks it into the `+` buffer, which is typically
linked to your system clipboard. Then you can just paste it into your CLI chat.

## Setup

If you're using [lazy.nvim](github.com/folke/lazy.nvim):

```
return {
  "chadnorvell/yank-ref.nvim",
  branch = "main",
  config = function()
    require("yank-ref").setup()
  end,
  keys = {
    {
      "<leader>cy",
      function()
        require("yank-ref").yank_ref_normal_mode()
      end,
      desc = "yank ref",
    },
    {
      "<leader>cy",
      function()
        require("yank-ref").yank_ref_visual_mode()
      end,
      mode = "v",
      desc = "yank ref",
    },
  },
```
