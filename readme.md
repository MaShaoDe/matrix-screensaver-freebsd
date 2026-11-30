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

## macOS (start after idle time)

`matrix` is plain C with ncurses and builds on macOS (Xcode Command Line
Tools: `xcode-select --install`). Idle start uses a LaunchAgent that opens a
full screen Terminal window with `matrix`. Any key quits, the window closes.

```
git clone https://github.com/MaShaoDe/matrix-screensaver-freebsd
cd matrix-screensaver-freebsd
make install-macos
launchctl load ~/Library/LaunchAgents/ch.ferienbsd.matrix-idle.plist
```

Idle time is set in `~/.config/matrix-idle.conf` (`IDLE_SECONDS=60`,
`MODE=--v` or `--h`). Changes apply within a few seconds. The first start asks
for permission to control Terminal and Finder (System Settings, Privacy and
Security, Automation). Stop it with
`launchctl unload ~/Library/LaunchAgents/ch.ferienbsd.matrix-idle.plist`.
This is not a native `.saver`, so it is independent of the macOS screen saver
setting.

## Port

Port template in `port/`. `port/distinfo` matches the release tarball of `v1.1.0`. After a new
release update it with `make makesum`.

## License

Code BSD-2-Clause, documentation CC-BY-4.0.
Copyright FerienBSD aka Marcel Sauder.
