<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright FerienBSD aka Marcel Sauder -->
# matrix-screensaver-freebsd

![Matrix screensaver on FreeBSD](docs/screensaver-matrix-freebsd.png)

Matrix-style screensaver for the FreeBSD console (ncurses).

```
matrix --v    # vertical waterfall (default)
matrix --h    # horizontal waterfall
```

Any key quits.

## Install

```
make
make install        # as root, PREFIX=/usr/local
```

## Start after idle time in an SSH session (tmux)

Run your SSH session inside `tmux` (`pkg install tmux`). Add to
`~/.tmux.conf` on the server (example in `contrib/tmux.conf`):

```
set -g lock-after-time 300
set -g lock-command "/usr/local/bin/matrix --v"
```

After 5 minutes without input tmux starts `matrix`, any key returns to the
session. Quick test: `tmux lock-session` inside tmux.

## Start after idle time (vt console, monitor at the server)

In `/etc/rc.conf`:

```
matrix_idle_enable="YES"
matrix_idle_timeout="300"
matrix_idle_mode="--v"
matrix_idle_vt="12"
```

Then `service matrix_idle start`. The saver runs on a free vt and switches
back after a key press. It does nothing while Xorg is running.

## macOS (tmux, start after idle time)

`matrix` is plain C with ncurses and builds on macOS (Xcode Command Line
Tools: `xcode-select --install`). The saver runs inside the Terminal window
you work in, via tmux (`brew install tmux`). Any key quits and you are back
in your shell.

```
git clone https://github.com/MaShaoDe/matrix-screensaver-freebsd
cd matrix-screensaver-freebsd
make install-user                 # installs ~/.local/bin/matrix
cat contrib/tmux-macos.conf >> ~/.tmux.conf
```

Idle time: `lock-after-time` in `~/.tmux.conf` (seconds, default 60). Apply
with `tmux source-file ~/.tmux.conf`. Quick test: `tmux lock-session`.

tmux in every new Terminal window: add to `~/.bash_profile` (zsh: `~/.zprofile`)

```
[ -z "$TMUX" ] && command -v tmux >/dev/null && exec tmux
```

`exit` then closes tmux and the window together. Not a native `.saver`, so it
is independent of the macOS screen saver setting.

## Port

Port template in `port/`. `port/distinfo` matches the release tarball of `v1.1.0`. After a new
release update it with `make makesum`.

## License

Code BSD-2-Clause, documentation CC-BY-4.0.
Copyright FerienBSD aka Marcel Sauder.
