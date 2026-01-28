# Cheat Sheet (tmux + nvim)

## tmux
- Prefix: `Ctrl-b`
- Split vertical (side-by-side): `Ctrl-b %`
- Split horizontal (stacked): `Ctrl-b "`
- Switch pane (no prefix): `Alt-h/j/k/l`
- Resize pane: `Ctrl-b` then `H/J/K/L`
- Close pane: `exit` or `Ctrl-b x`
- Resize with prompt: `Ctrl-b :` then `resize-pane -R 20` (or `-L/-U/-D`)

## nvim (minimal setup)
- Leader: `Space`
- Save: `<leader>w`
- Quit window: `<leader>q`
- Quit all (force): `<leader>Q`
- Find files: `<leader>ff`
- Live grep: `<leader>fg`
- Buffers: `<leader>fb`
- File browser: `<leader>fd`
- Help tags: `<leader>fh`
- Next buffer: `<leader>bn`
- Previous buffer: `<leader>bp`
- Delete buffer: `<leader>bd`
- Quick next buffer: `<leader>j`
- Quick previous buffer: `<leader>k`
- Terminal (bottom split): `<leader>r`

## nvim LSP (Python)
- Go to definition: `gd`
- Go to declaration: `gD`
- Go to implementation: `gi`
- References: `gr`
- Hover docs: `K`
- Rename: `<leader>rn`
- Code action: `<leader>ca`
- Format: `<leader>f`

## nvim Debugger (DAP)
- Continue: `<leader>dc`
- Step over: `<leader>dn`
- Step into: `<leader>di`
- Step out: `<leader>do`
- Terminate: `<leader>dq`
- Hover value: `<leader>dh`
- Open REPL: `<leader>dr`
- Toggle breakpoint: `<leader>b`
- Conditional breakpoint: `<leader>B`
- Toggle debug UI: `<leader>du`
