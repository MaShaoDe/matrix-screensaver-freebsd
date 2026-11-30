# Copyright (c) FerienBSD aka Marcel Sauder
# SPDX-License-Identifier: BSD-2-Clause

PREFIX?=	/usr/local
DESTDIR?=
CC?=		cc
CFLAGS?=	-O2
VERSION=	1.2.1
USER_PREFIX?=	${HOME}/.local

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

install-user: all
	install -d ${USER_PREFIX}/bin
	install -m 755 matrix ${USER_PREFIX}/bin/matrix

clean:
	rm -f matrix

.PHONY: all install install-user clean
