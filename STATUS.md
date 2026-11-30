<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# STATUS

Version: 1.2.0 (proposal, tag and release by Marcel)

- matrix (--v, --h): runs on FreeBSD (Odroid), confirmed.
- matrix-idle: start after idle time confirmed by process check (pgrep).
- tmux idle start (contrib/tmux.conf): runs in an SSH session, confirmed.
- macOS idle start (macos/, make install-macos): shell syntax and plist checked on Linux, not run on macOS yet.
- Open: test macOS idle start on a MacBook (HIDIdleTime, full screen Terminal, Automation permission).
- Open: saver screen output on the monitor not seen yet (remote server).
- Open: check the man page with mandoc.
- Open: build the port on FreeBSD (distinfo for v1.1.0 is in port/distinfo, checksum computed on Linux).
- Open: port maintainer address (currently noreply).
- Proposal: default saver vt 12.
