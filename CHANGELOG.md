<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Changelog

## 1.2.1

- macOS: LaunchAgent removed (it opened extra Terminal windows). Idle start now via tmux, example in contrib/tmux-macos.conf.
- Makefile: `install-user` (installs to ~/.local/bin), `macos` and `install-macos` removed.
- readme.md describes the macOS tmux setup.

## 1.2.0

- macOS: idle start via LaunchAgent (`macos/`), idle time configurable in `~/.config/matrix-idle.conf` (default 60 s).
- Makefile: targets `macos` and `install-macos`.
- readme.md describes the macOS setup.

## 1.1.1

- Port: distinfo for release v1.1.0 added.

## 1.1.0

- Idle start in SSH sessions via tmux (`lock-after-time`, `lock-command`), example in contrib/tmux.conf.
- readme.md and man page describe the tmux setup.

## 1.0.4

- Docs and code comments translated to English.

## 1.0.3

- License changed from GPL-3.0-only to BSD-2-Clause (docs stay CC-BY-4.0).

## 1.0.2

- Docs: title image in docs/ and in readme.md.

## 1.0.1

- matrix-idle: saver vt device name in hexadecimal (ttyvb instead of ttyv11).
- matrix-idle: vidcontrol gets the console device as input.
- Default vt changed from 15 to 12 (many systems only have 12 vts).

## 1.0.0

- matrix: Matrix screensaver with `--v` and `--h`, all green.
- matrix-idle and rc.d script for starting after idle time on the vt console.
- Man page, Makefile and port template.
