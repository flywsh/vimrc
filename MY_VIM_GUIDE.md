# My Vim Guide

Leader key is `,` (set in `vimrcs/basic.vim`). Config load order (from `~/.vimrc`):
`basic.vim` → `filetypes.vim` → `plugins_config.vim` → `extended.vim` → `my_configs.vim` (wins on conflicts) → `coc_config.vim`.

Edit your config with `,e` (it re-sources itself on save).

---

## 1. Code intelligence — coc.nvim (+ clangd, pyright, cmake, sh, snippets, json, perl, xml)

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
| `,ti` | Toggle inlay hints |
| `<Tab>` / `<S-Tab>` | Cycle completion menu; `<C-y>` accepts; `<C-@>` (Ctrl-Space) forces completion |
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

**Snippets (coc-snippets)** — snippet entries appear in the completion menu (marked `~` / `[S]`, and include all vim-snippets).
Pick one and press `<C-y>` to expand; `<C-j>` / `<C-k>` jump to next / previous placeholder.
`:CocList snippets` lists available snippets; `:CocCommand snippets.editSnippets` adds your own for the current filetype.

**coc-cmake** — completion and hover docs for commands/variables in `CMakeLists.txt` / `*.cmake`.
**coc-sh** — Bash/sh language server: completion, hover docs, go-to-definition for functions and variables, diagnostics.

## 2. Files & navigation

| Plugin | Keys | Use |
|---|---|---|
| **fzf.vim** | `,f` or `<C-p>` | Fuzzy-find files in the project (`:Files`, uses `$FZF_DEFAULT_COMMAND` = ripgrep) |
| | `,ff` | Recently opened files (`:History`) |
| | `,o` | Open buffers (`:Buffers`) |
| | `,l` | Fuzzy-search lines in the current file (`:BLines`) |
| **NERDTree** | `,nn` toggle, `,nf` reveal current file, `,nb` bookmark | In tree: `o` open, `s`/`i` open in vsplit/split, `m` file menu (add/move/delete), `I` show hidden, `R` refresh, `?` help |
| **a.vim** | `,a`, `,as`, `,av`, `,at` | Switch header ↔ source (same window / split / vsplit / tab) |
| **vim-tmux-navigator** | `<C-h/j/k/l>` | Move between Vim splits *and* tmux panes seamlessly |
| **open_file_under_cursor** | `gf` | Opens file under cursor (also handles `file:line`) |

Inside any fzf window: type to filter, `Enter` open, `Ctrl-v` / `Ctrl-x` / `Ctrl-t` open in vsplit / split / tab, `Tab` multi-select (`:Rg` sends selections to quickfix), `Ctrl-/` toggle preview, `Esc` cancel.

Built-in reminders: `<C-o>`/`<C-i>` jump back/forward, `<C-w>=` equalise splits, `,c` close window.

## 3. Searching

| Keys | Use |
|---|---|
| `,/` | Live project-wide ripgrep with preview (`:Rg`) — type to search |
| `,*` | `:Rg` for the word under cursor |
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

**Fugitive** — `:Git` (status: `s` stage, `u` unstage, `=` diff, `cc` commit), `:Git blame`, `:Gdiffsplit`, `:Gread`, `:Gwrite`, `:Git log`, `,gc` fuzzy-browse commits (`:Commits`). In diffs: `,dg` diffget, `,dp` diffput.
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
| **yankstack** | After pasting, `<M-p>` / `<M-P>` cycles through older / newer yanks (`<C-n>` also = newer) |
| **snipmate + vim-snippets** | Type a trigger (e.g. `for`, `cl`) and press `<C-j>` (or use coc-snippets from the menu, see §1) |
| **vim-sleuth** | Automatic: detects each file's indentation (tabs/spaces, width) from its content and neighbouring files. Falls back to your 3-space default. `:verbose set sw?` shows what it chose |
| **vim-oscyank + xclip** | Automatic: every `y` yank goes to the desktop clipboard (paste with `Ctrl+V` in desktop apps) **and** the tmux buffer (`Ctrl-a ]`). Manual: visual-select then `:OSCYankVisual` |
| **Goyo** | `,z` distraction-free mode |
| **windsurf (Codeium)** | AI completion. Run `:Codeium Auth` once. `<Tab>` belongs to coc, so `<M-]>` / `<M-[>` cycle suggestions; to accept, map a key e.g. `imap <script><silent><nowait><expr> <C-g> codeium#Accept()`. `:Codeium Disable` / `Enable` |

## 7. Language/syntax packs in use
`vim-cpp-modern` (C/C++11–26: attributes, concepts, coroutines, std library; member and attribute highlighting enabled), `vim-go` (`:GoBuild`, `:GoTest`, `:GoDef`), `rust.vim`, `vim-markdown`, `nginx.vim`.

## 8. Look & feel
`gruvbox` colorscheme, `lightline` statusline (shows coc status), `set_tabline`.


## 9. Editor settings (in `my_configs.vim`)

| Setting | Effect |
|---|---|
| `scrolloff=5` / `sidescrolloff=8` | Always keeps 5 lines / 8 columns of context around the cursor |
| `splitright` / `splitbelow` | `:vsplit` opens to the right, `:split` below |
| `timeoutlen=400` / `ttimeoutlen=10` | Multi-key mappings wait 0.4 s; `Esc` and Alt keys respond instantly |
| `wildoptions=pum,fuzzy` | `:e`, `:b`, `:help` completion shows a popup menu with fuzzy matching |
| `smoothscroll` | Scrolling through long wrapped lines moves by screen line |
| `jumpoptions=stack` | `<C-o>` / `<C-i>` behave like browser back/forward (jumping somewhere new discards the "forward" list) |
| `foldmethod=syntax`, `foldlevel=99` | Code folding, all open by default: `za` toggle, `zc` / `zo` close / open, `zM` / `zR` close / open all |
| `diffopt+=algorithm:histogram,linematch:60` | Cleaner, better-aligned diffs in `vimdiff` / `:Gdiffsplit` |

**Clipboard:** GNOME Terminal ignores OSC 52, so the desktop copy is done by `xclip` (installed at `~/.local/bin/xclip`, taken from the EPEL 9 package) through `$DISPLAY`. OSC 52 still fills the tmux buffer because `~/.tmux.conf` has `set -s set-clipboard on`. tmux copy-mode `y` also uses xclip, so it copies to the desktop too.
