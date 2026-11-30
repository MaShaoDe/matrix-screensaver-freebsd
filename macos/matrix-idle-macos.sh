#!/bin/sh
# Copyright (c) FerienBSD aka Marcel Sauder
# SPDX-License-Identifier: BSD-2-Clause
#
# matrix-idle-macos: starts matrix(1) in a full screen Terminal window after
# idle time on macOS. Idle time comes from HIDIdleTime (ioreg), so keyboard,
# mouse and trackpad count. Settings are read from the config file on every
# poll, so changes take effect without a restart.
#
# Config file (default ~/.config/matrix-idle.conf):
#   IDLE_SECONDS=60
#   MODE=--v

CONF=${MATRIX_IDLE_CONF:-$HOME/.config/matrix-idle.conf}
MATRIX=${MATRIX_IDLE_PROG:-$HOME/.local/bin/matrix}
POLL=5

while :; do
	sleep "$POLL"

	IDLE_SECONDS=60
	MODE=--v
	[ -r "$CONF" ] && . "$CONF"
	case "$IDLE_SECONDS" in
	'' | *[!0-9]*) IDLE_SECONDS=60 ;;
	esac
	case "$MODE" in
	--v | --h) ;;
	*) MODE=--v ;;
	esac

	# Already running: do nothing.
	if pgrep -x matrix >/dev/null 2>&1; then
		continue
	fi

	idle=$(/usr/sbin/ioreg -c IOHIDSystem 2>/dev/null |
	    awk '/HIDIdleTime/ { print int($NF / 1000000000); exit }')
	[ -n "$idle" ] || continue
	[ "$idle" -lt "$IDLE_SECONDS" ] && continue

	[ -x "$MATRIX" ] || continue

	/usr/bin/osascript <<OSA >/dev/null 2>&1
tell application "Terminal"
	activate
	do script "clear; exec '$MATRIX' $MODE"
	try
		tell application "Finder" to set b to bounds of window of desktop
		set bounds of front window to b
	end try
end tell
OSA
	# Give the window time to start matrix before the next check.
	sleep 10
done
