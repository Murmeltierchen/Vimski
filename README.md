# Vimski

A custom Neovim config

## Requirements

- [Neovim](https://github.com/neovim/neovim)
- Some terminal with true color support (for example [kitty](https://github.com/kovidgoyal/kitty))
- Some Nerd-Font
- [tmux](https://github.com/tmux/tmux)
- [ImageMagick](https://github.com/ImageMagick/ImageMagick)
- [Tree-sitter CLI](https://www.npmjs.com/package/tree-sitter-cli)

### Optional (Language Support)

- [rustup](https://rustup.rs/) _(Rust)_

## Installation

### Linux/Mac

```sh
git clone --depth 1 git@github.com:Murmeltierchen/vimski.git ~/.config/nvim
nvim
```

### Rust Setup (Optional)

`rust-analyzer` is intentionally managed via `rustup` instead of Mason so it always matches the active project
toolchain:

```sh
rustup component add rust-analyzer
```

#### Faster test runner (optional, automatically picked up by `rustaceanvim`):

```sh
cargo install cargo-nextest --locked
```

## Custom Commands

- Toggle formatting on save (default: on)
    - `:FormatEnable` - Enable formatting on save
    - `:FormatDisable` - Disable formatting on save for current file
    - `:FormatDisable!` - Disable formatting on save globally

## Custom Keybinds

Default bind for `Leader`: `Space`

### Single Keys

- `Esc`
    - `[n]` Exit git view
    - `[t]` Exit terminal mode
    - `[i]` Close suggestions window
- `F5` - Check file for changes
- `K` - Show hover menu

### Using Shift

- `Shift + <Up/Down/Left/Right>` - Switch window
- `Shift + Tab` - Dedent current line
- `Shift + F5` - Restart language server

### Using Ctrl

- `Ctrl + <Up/Down>` - Navigate 10 lines up/down
- `Ctrl + <0..9>` - Open terminal with ID
- `Ctrl + Space` - Open selection for previous files
- `Ctrl + Backspace` - Delete word in front of cursor
- `Ctrl + Delete` - Delete word after cursor
- `Ctrl + Enter` - Select colorscheme
- `Ctrl + Tab` - Indent current line
- `Ctrl + #` - Open selection of running terminals
- `Ctrl + ,` - Open new AI split
- `Ctrl + a` - Send file/selection to AI
- `Ctrl + b` - Toggle background transparency
- `Ctrl + d` - Go to Definition or References
- `Ctrl + g` - Open live grep
- `Ctrl + n` - Focus file tree
- `Ctrl + p` - Search git files
- `Ctrl + r` - Rename running terminal
- `Ctrl + s` - Format file
- `Ctrl + t` - Show TODOs

### Using Shift and Ctrl

- `Ctrl + Shift + <Up/Down>` - Move line up/down
- `Ctrl + Shift + 7` - Comment current line / visual selection
- `Ctrl + Shift + <p/n>` - Open previous/next harpoon file
- `Ctrl + Shift + d` - Open git file diff
- `Ctrl + Shift + h` - Open git history
- `Ctrl + Shift + i` - Open input for git diff

### Using Leader

- `Leader` - Show all `Leader` keybinds
- `Leader -> Leader` - Open selection for files in buffer
- `Leader -> b` - Toggle git blame
- `Leader -> ca` - Show code actions
- `Leader -> h` - Show hovered git changes
- `Leader -> ha` - Show all git changes
- `Leader -> i` - Go to implementation
- `Leader -> n` - Hide marking after search
- `Leader -> pd` - Go to declaration
- `Leader -> ph` - Toggle inlay hints
- `Leader -> pt` - Go to type definition
- `Leader -> rn` - Rename
- `Leader -> t` - Test file
- `Leader -> ta` - Test all files
- `Leader -> x` - Show problems
