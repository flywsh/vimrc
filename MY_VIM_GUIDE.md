# My Vim Guide

Leader key is `,` (set in `vimrcs/basic.vim`). Config load order (from `~/.vimrc`):
`basic.vim` → `filetypes.vim` → `plugins_config.vim` → `extended.vim` → `my_configs.vim` (wins on conflicts) → `coc_config.vim`.

Edit your config with `,e` (it re-sources itself on save).

---

## 1. Code intelligence — coc.nvim (+ clangd, pyright, json, perl, xml)

| Key / command | What it does |
|---|---|
| `gd` / `gy` / `gi` / `gr` | Go to definition / type definition / implementation / references |
| `,gv` | Go to definition in a vertical split |
| `K` | Hover docs |
| `[g` / `]g` | Previous / next diagnostic |
| `,k` | Close any stuck coc popup (they also auto-close on window switch / insert; mouse users can click the `X`) |
| `,qf` | Apply quick fix for the current line |
| `,rn` | Rename symbol (project-wide) |
| `,re` / `,r` | Refactor code actions |
| `,cl` | Run code lens action |
| `,ti` | Toggle inlay hints |
| `<Tab>` / `<S-Tab>` | Cycle completion menu; `<C-@>` (Ctrl-Space) forces completion |
| `<C-f>` / `<C-b>` | Scroll hover/float windows |
| `if` `af` `ic` `ac` | Text objects: inside/around function, class (e.g. `daf`, `vic`) |
| `<C-s>` | Expand selection by syntax range |
| `:Format` / `:OR` | Format buffer / organize imports |
| `<space>a` | List all diagnostics |
| `<space>o` | Outline of current file (symbols) |
| `<space>s` | Search workspace symbols |
| `<space>c` / `<space>e` | Coc commands / extensions |
| `<space>j` `<space>k` `<space>p` | Next / prev / resume last list |

C/C++: clangd needs a `compile_commands.json` at the project root (`cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON`, then symlink it). Use `:CocCommand clangd.switchSourceHeader` to swap .h/.cpp.

Files are auto-formatted with `/app/mgr/bin/clang-format` on save (C/C++).

## 2. Files & navigation

| Plugin | Keys | Use |
|---|---|---|
| **fzf** | `,f` | Fuzzy-find files (fast; ignores via `$FZF_DEFAULT_COMMAND`) |
| **CtrlP** | `<C-p>` | Fuzzy file finder (fallback); `<C-f>/<C-b>` inside cycles to buffers/MRU mode |
| **MRU** | `,ff` | Recently opened files |
| **BufExplorer** | `,o` | List open buffers; `Enter` open, `d` delete |
| **NERDTree** | `,nn` toggle, `,nf` reveal current file, `,nb` bookmark | In tree: `o` open, `s`/`i` open in vsplit/split, `m` file menu (add/move/delete), `I` show hidden, `R` refresh, `?` help |
| **a.vim** | `,a`, `,as`, `,av`, `,at` | Switch header ↔ source (same window / split / vsplit / tab) |
| **vim-tmux-navigator** | `<C-h/j/k/l>` | Move between Vim splits *and* tmux panes seamlessly |
| **open_file_under_cursor** | `gf` | Opens file under cursor (also handles `file:line`) |

Built-in reminders: `<C-o>`/`<C-i>` jump back/forward, `<C-w>=` equalise splits, `,c` close window.

## 3. Searching

| Keys | Use |
|---|---|
| `,gg` | ripgrep the word under cursor into quickfix |
| `,g` | `:Ack ` prompt — type a pattern |
| `,ga` | Append results to quickfix (`:AckAdd`) |
| `,gl` / `,gla` | Same but into location list |
| `,cc` | Open quickfix; `,n` / `,p` next / previous result |
| Visual `,r` | Search & replace selected text |

## 4. Build & debug

**AsyncRun** — `,b` runs `~/.local/bin/md` in background, output in quickfix (height 12). `,v` toggles the quickfix window. `:AsyncRun <cmd>` for anything else; `:AsyncStop` to cancel.

**Vimspector** (HUMAN mappings) — needs a `.vimspector.json` in the project.

| Key | Action |
|---|---|
| `F5` | Start / continue |
| `F3` | Stop · `,st` reset (close UI) · `,4` restart |
| `F6` | Pause |
| `F9` | Toggle breakpoint · `,F9` conditional breakpoint |
| `F10` / `F11` / `F12` | Step over / into / out |
| `,-` / `,=` | Up / down stack frame |
| `,i` | Evaluate expression under cursor (also visual) |
| `,bb` | Breakpoints window |

## 5. Git

**Fugitive** — `:Git` (status: `s` stage, `u` unstage, `=` diff, `cc` commit), `:Git blame`, `:Gdiffsplit`, `:Gread`, `:Gwrite`, `:Git log`. In diffs: `,dg` diffget, `,dp` diffput.
**GitGutter** — `,d` toggle signs; `]c` / `[c` next/prev hunk; `:GitGutterStageHunk`, `:GitGutterUndoHunk`, `:GitGutterPreviewHunk`.
**git-lens** — inline blame for the current line (enabled by `g:GIT_LENS_ENABLED`; needs Vim 9).

## 6. Editing power tools

| Plugin | Usage |
|---|---|
| **surround** | `cs"'` change quotes, `ds(` delete parens, `ysiw)` wrap word, visual `S"` |
| **commentary** | `gcc` toggle line comment, `gc` + motion (`gcap` paragraph), visual `gc` |
| **repeat** | Makes `.` work for surround/commentary |
| **abolish** | `:S/foo{,s}/bar{,s}/g` smart replace; `crs` snake_case, `crc` camelCase, `cru` UPPER |
| **tabular** | `:Tab /=` align on `=`; `:Tab /,` etc. |
| **indent-object** | `ii` / `ai` indent-level text objects (great for Python) |
| **expand-region** | `+` / `_` grow / shrink visual selection |
| **yankstack** | After pasting, `<M-p>` / `<M-P>` cycles through older yanks |
| **snipmate + vim-snippets** | Type a trigger (e.g. `for`, `cl`) and press `<C-j>` |
| **Goyo** | `,z` distraction-free mode |
| **windsurf (Codeium)** | AI completion. Run `:Codeium Auth` once. `<Tab>` belongs to coc, so `<M-]>` / `<M-[>` cycle suggestions; to accept, map a key e.g. `imap <script><silent><nowait><expr> <C-g> codeium#Accept()`. `:Codeium Disable` / `Enable` |

## 7. Language/syntax packs in use
`vim-cpp-enhanced-highlight`, `vim-go` (`:GoBuild`, `:GoTest`, `:GoDef`), `rust.vim`, `vim-markdown`.

## 8. Look & feel
`gruvbox` colorscheme, `lightline` statusline (shows coc status), `set_tabline`.

