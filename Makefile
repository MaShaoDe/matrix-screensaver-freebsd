# Copyright (c) FerienBSD aka Marcel Sauder
# SPDX-License-Identifier: BSD-2-Clause

PREFIX?=	/usr/local
DESTDIR?=
CC?=		cc
CFLAGS?=	-O2
VERSION=	1.2.0
MACOS_PREFIX?=	${HOME}/.local

all: matrix

matrix: src/matrix.c
	${CC} ${CFLAGS} -Wall -o matrix src/matrix.c -lncurses

install: all
	install -d ${DESTDIR}${PREFIX}/bin
	install -d ${DESTDIR}${PREFIX}/sbin
	install -d ${DESTDIR}${PREFIX}/etc/rc.d
	install -d ${DESTDIR}${PREFIX}/share/man/man1
	install -m 755 matrix ${DESTDIR}${PREFIX}/bin/matrix
	install -m 755 sbin/matrix-idle.sh ${DESTDIR}${PREFIX}/sbin/matrix-idle
	install -m 555 rc.d/matrix_idle ${DESTDIR}${PREFIX}/etc/rc.d/matrix_idle
	install -m 444 man/matrix.1 ${DESTDIR}${PREFIX}/share/man/man1/matrix.1

macos: matrix

install-macos: macos
	install -d ${MACOS_PREFIX}/bin
	install -d ${HOME}/Library/LaunchAgents
	install -d ${HOME}/.config
	install -m 755 matrix ${MACOS_PREFIX}/bin/matrix
	install -m 755 macos/matrix-idle-macos.sh ${MACOS_PREFIX}/bin/matrix-idle-macos
	sed 's|@PREFIX@|${MACOS_PREFIX}|g' macos/ch.ferienbsd.matrix-idle.plist \
	    >${HOME}/Library/LaunchAgents/ch.ferienbsd.matrix-idle.plist
	test -e ${HOME}/.config/matrix-idle.conf || \
	    install -m 644 macos/matrix-idle.conf ${HOME}/.config/matrix-idle.conf
	@echo "Next: launchctl load ${HOME}/Library/LaunchAgents/ch.ferienbsd.matrix-idle.plist"

clean:
	rm -f matrix

.PHONY: all install macos install-macos clean
