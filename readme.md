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

## Start after idle time (vt console)

In `/etc/rc.conf`:

```
matrix_idle_enable="YES"
matrix_idle_timeout="300"
matrix_idle_mode="--v"
matrix_idle_vt="12"
```

Then `service matrix_idle start`. The saver runs on a free vt and switches
back after a key press. It does nothing while Xorg is running.

## Port

Port template in `port/`. `distinfo` is missing on purpose, create it after
the release with `make makesum`.

## License

Code BSD-2-Clause, documentation CC-BY-4.0.
Copyright FerienBSD aka Marcel Sauder.
