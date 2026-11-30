<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# STATUS

Version: 1.2.1 (proposal, tag and release by Marcel)

- matrix (--v, --h): runs on FreeBSD (Odroid), confirmed.
- matrix-idle: start after idle time confirmed by process check (pgrep).
- tmux idle start (contrib/tmux.conf): runs in an SSH session, confirmed.
- macOS idle start via tmux (contrib/tmux-macos.conf): set up on a MacBook, idle start not confirmed yet.
- Open: confirm macOS tmux idle start (screen output after lock-after-time).
- Open: saver screen output on the monitor not seen yet (remote server).
- Open: check the man page with mandoc.
- Open: build the port on FreeBSD (distinfo for v1.1.0 is in port/distinfo, checksum computed on Linux).
- Open: port maintainer address (currently noreply).
- Proposal: default saver vt 12.
