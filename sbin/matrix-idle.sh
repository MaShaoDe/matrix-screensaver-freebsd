#!/bin/sh
# Copyright (c) FerienBSD aka Marcel Sauder
# SPDX-License-Identifier: BSD-2-Clause
#
# matrix-idle: starts matrix(1) on the FreeBSD console (vt) after idle time.
# Idea: idle time is taken from the access time of the devices /dev/ttyv0 to
# /dev/ttyv7 (like w(1)). The saver runs on a free vt
# (default: vt 12 = ttyvb). After a key press it switches back to the vt
# where the last typing happened.

TIMEOUT=${MATRIX_IDLE_TIMEOUT:-300}
MODE=${MATRIX_IDLE_MODE:---v}
SAVER_VT=${MATRIX_IDLE_VT:-12}
MATRIX=${MATRIX_IDLE_PROG:-/usr/local/bin/matrix}
POLL=5
last_exit=0

while :; do
	sleep "$POLL"

	# If X11 is running, do nothing (it would disturb the display).
	if pgrep -x Xorg >/dev/null 2>&1; then
		continue
	fi

	now=$(date +%s)
	newest=0
	newest_n=0
	for n in 0 1 2 3 4 5 6 7; do
		t=$(stat -f %a "/dev/ttyv$n" 2>/dev/null) || continue
		if [ "$t" -gt "$newest" ]; then
			newest=$t
			newest_n=$n
		fi
	done
	[ "$newest" -eq 0 ] && continue
	[ "$last_exit" -gt "$newest" ] && newest=$last_exit
	[ $((now - newest)) -lt "$TIMEOUT" ] && continue

	back=$((newest_n + 1))
	# Device name of the saver vt: hexadecimal from the 11th terminal (ttyva, ttyvb)
	tty="/dev/ttyv$(printf '%x' $((SAVER_VT - 1)))"

	# vidcontrol needs a console device as input
	vidcontrol -s "$SAVER_VT" <"$tty" || continue
	TERM=xterm "$MATRIX" $MODE <"$tty" >"$tty" 2>&1
	vidcontrol -s "$back" <"$tty"
	last_exit=$(date +%s)
done
