<!-- SPDX-License-Identifier: CC-BY-4.0 -->
<!-- Copyright FerienBSD aka Marcel Sauder -->
# matrix-screensaver-freebsd

![Matrix-Screensaver auf FreeBSD](docs/screensaver-matrix-freebsd.png)

Matrix-Screensaver für die FreeBSD-Konsole (ncurses).

```
matrix --v    # vertikaler Wasserfall (Standard)
matrix --h    # horizontaler Wasserfall
```

Jede Taste beendet.

## Installieren

```
make
make install        # als root, PREFIX=/usr/local
```

## Start nach Leerlauf (vt-Konsole)

In `/etc/rc.conf`:

```
matrix_idle_enable="YES"
matrix_idle_timeout="300"
matrix_idle_mode="--v"
matrix_idle_vt="12"
```

Dann `service matrix_idle start`. Der Saver läuft auf einer freien vt und
schaltet nach einer Taste zurück. Mit laufendem Xorg tut er nichts.

## Port

Port-Vorlage in `port/`. `distinfo` fehlt bewusst, erst nach dem Release
mit `make makesum` erzeugen.

## Lizenz

Code BSD-2-Clause, Doku CC-BY-4.0. Copyright FerienBSD aka Marcel Sauder.
