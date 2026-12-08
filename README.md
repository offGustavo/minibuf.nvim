# minibuf.nvim

Emacs-style minibuffer completion (vertico / ivy look) for Neovim's **default cmdline**,
drawn by **ui2**. Press `:` as usual; candidates show as a vertical list under the prompt,
:nside ui2's own cmd buffer/window (it grows upward over the windows above, like a minibuffer).
No custom floating windows and no replacement cmdline: the plugin wraps
`vim._core.ui2.cmdline.cmdline_show` / `cmdline_hide` and appends rows after the prompt.

- Requires Neovim >= 0.12.0 

## Install

```lua
-- init.lua (vim.pack, or put the folder on 'runtimepath'; do not lazy-load)
vim.pack.add({ 'https://github.com/<you>/minibuf.nvim' })

require('vim._core.ui2').enable({ msg = { targets = 'msg' } })
require('minibuf').setup({
  style = 'vertico', -- or 'ivy'
})
```

## Keys (cmdline mode)

| key                          | action                                              |
| ---------------------------- | --------------------------------------------------- |
| `<C-n>` `<Down>`             | next candidate                                      |
| `<C-p>` `<Up>` `<S-Tab>`     | previous candidate                                  |
| `<Tab>`                      | insert the highlighted candidate (list refreshes)   |
| `<CR>`                       | run what you typed; after moving the selection, use the highlighted candidate and run it (a directory is entered instead) |
| `<M-n>` `<M-p>`              | cmdline history (the old Down/Up)                   |

With no candidates, every key falls through to its normal behavior.

## Options

```lua
require('minibuf').setup({
  style = 'vertico',   -- 'vertico': "» " marker + count on the right; 'ivy': "(3/42) " count on the left
  max_height = 10,
  cycle = true,
  fuzzy = true,        -- matchfuzzypos() ranking, match chars highlighted
  fuzzy_limit = 20000,
  types = { [':'] = true, ['@'] = false }, -- '@' = input() with completion
  enter = 'accept',    -- or 'execute' (always run exactly what is typed)
  descend_dirs = true,
  enable_ui2 = true,
  keys = { next = {...}, prev = {...}, complete = {...}, accept = {...}, history_next = {...}, history_prev = {...} },
})
```

Highlights (all `default` links, override freely): `MinibufSelected` (PmenuSel),
`MinibufMatch` (Special), `MinibufMarker` (Special), `MinibufCount` (Comment).

## Notes

- ui2 is experimental and `vim._core.*` is private API; this plugin depends on
  `ui2.bufs.cmd`, `ui2.wins.cmd`, `ui2.cmdheight`, `ui2.cmd.erow` and the `cmdline_show` /
  `cmdline_hide` handlers. If ui2 changes, the plugin disables itself and reports the error
  instead of breaking the cmdline.
- Don't combine with plugins that force native `wildtrigger()` popup menus (e.g. mini.cmdline autocomplete).
