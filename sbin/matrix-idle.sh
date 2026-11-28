#!/bin/sh
# Copyright (c) FerienBSD aka Marcel Sauder
# SPDX-License-Identifier: GPL-3.0-only
#
# matrix-idle: startet matrix(1) auf der FreeBSD-Konsole (vt) nach Leerlauf.
# Idee: Der Leerlauf wird aus der Zugriffszeit der Geraete /dev/ttyv0 bis
# /dev/ttyv7 bestimmt (wie w(1)). Der Saver laeuft auf einer freien vt
# (Standard: vt 12 = ttyvb). Nach einer Taste wird auf die vt
# zurueckgeschaltet, auf der zuletzt getippt wurde.

TIMEOUT=${MATRIX_IDLE_TIMEOUT:-300}
MODE=${MATRIX_IDLE_MODE:---v}
SAVER_VT=${MATRIX_IDLE_VT:-12}
MATRIX=${MATRIX_IDLE_PROG:-/usr/local/bin/matrix}
POLL=5
last_exit=0

while :; do
	sleep "$POLL"

	# Laeuft X11, nichts tun (wuerde die Anzeige stoeren).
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
	# Geraetename der Saver-vt: ab dem 11. Terminal hexadezimal (ttyva, ttyvb)
	tty="/dev/ttyv$(printf '%x' $((SAVER_VT - 1)))"

	# vidcontrol braucht ein Konsolengeraet als Eingabe
	vidcontrol -s "$SAVER_VT" <"$tty" || continue
	TERM=xterm "$MATRIX" $MODE <"$tty" >"$tty" 2>&1
	vidcontrol -s "$back" <"$tty"
	last_exit=$(date +%s)
done
