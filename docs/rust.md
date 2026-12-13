# Rust

New to Rust? After `gnc-rust install`, follow the course in
[rust-learn.md](rust-learn.md): `gnc-learn rust`, or `u` in the `gnc-learn` menu.

Rust isn't preinstalled; one command adds it, set up for the right hand and
for every editor in the kit:

```
gnc-rust            # what's here (changes nothing)
gnc-rust install    # everything below; asks first, safe to run again
gnc-rust here       # bacon beside the editor, for the project in this folder
gnc-rust update     # newer Rust, bacon and nextest
```

## What `gnc-rust install` adds

| Piece | Where from | What for |
|---|---|---|
| rustup, stable toolchain | Fedora (`rustup`), then `~/.cargo` | `cargo`, `rustc`; nightly when you need it (`rustup toolchain add nightly`) |
| rust-analyzer, clippy, rustfmt, rust-src | rustup components | the language server every editor uses, lints, formatting |
| mold | Fedora | links much faster than the default linker (set in `~/.cargo/config.toml`) |
| lldb (with `lldb-dap`) | Fedora | debugger; Helix and LazyVim talk to it |
| just | Fedora | per-project commands in a `justfile` |
| bacon | `cargo install` | checks the project on every save, in its own column |
| cargo-nextest | `cargo install` | faster test runs, clearer failures |

It uses rustup rather than Fedora's `rust` / `cargo` packages, so you get the
current stable release and can add nightly or other targets. The first install
builds bacon and nextest from source: a few minutes. Every dnf run takes a
snapshot first, so `gnc-snapshots undo` takes the Fedora packages back.

## Editors

rust-analyzer comes from rustup (`~/.cargo/bin`), and every editor finds it there.

- **LazyVim**: `gnc-rust install` turns on the Rust extra (in
  `~/.config/nvim/lazyvim.json`, the same as `:LazyExtras`): rustaceanvim,
  crates.nvim for `Cargo.toml`, and debugging through codelldb. The next start
  of `nvim` installs it.
- **Helix**: clippy instead of `cargo check`, so lints show inline as you save
  (`~/.config/helix/languages.toml`). Debugging: `:debug-start` (lldb-dap).
- **Fresh** and **Zed**: nothing to set; they start rust-analyzer by themselves.

Started from the launcher instead of a terminal, an editor sees
`~/.cargo/bin` from the next login on.

## bacon beside the editor

In a project folder, `gnc-rust here` opens bacon in a new terminal. niri puts
it in the column right of the editor. It rebuilds on every save and lists
errors and warnings, worst first.

| Key | Does |
|---|---|
| `h` / `t` | scroll down / up (PgDn / PgUp a page) |
| F6 | `cargo check` |
| F7 | `cargo clippy` |
| F8 | tests (`cargo nextest`) |
| F9 | `cargo run` |
| F5 | run the current job again |
| `?` | bacon's help (`h` scrolls now) |
| `q` / Esc | quit / back to the previous job |

The keys live in `~/.config/bacon/prefs.toml`; project jobs go in a
`bacon.toml` next to `Cargo.toml` (`bacon --init`).

## What it never touches

`gnc-rust install` only adds what's missing. If you already configure
rust-analyzer in Helix, have `[keybindings]` in bacon's prefs, or have a
Linux `[target…]` table in `~/.cargo/config.toml`, it leaves the file alone and
prints the line to add yourself. It writes these new files:
`~/.config/fish/conf.d/gnc-rust.fish`, `~/.bashrc.d/gnc-rust.sh` and
`~/.config/environment.d/50-gnc-rust.conf` (the PATH).

## Keep builds off the system

To keep a project's build dependencies (C libraries, `-devel` packages) out
of the base system, build it in a toolbox: `toolbox create`, `toolbox enter`,
then `sudo dnf install` the `-devel` packages in there. Your home folder is
shared, so the same `~/.cargo` toolchain, bacon and editor settings work inside.
This helps most on a work laptop.

## Remove it

```
rustup self uninstall                      # the toolchain and ~/.cargo
sudo dnf remove mold lldb just rustup
rm ~/.config/fish/conf.d/gnc-rust.fish ~/.bashrc.d/gnc-rust.sh ~/.config/environment.d/50-gnc-rust.conf
```

Then delete the `gnc-rust` lines in `~/.cargo/config.toml`,
`~/.config/helix/languages.toml` and `~/.config/bacon/prefs.toml`, and turn the
Rust extra off in `:LazyExtras`.
