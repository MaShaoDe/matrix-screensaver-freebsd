<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# STATUS

Version: 1.0.1 (Vorschlag, Tag und Release macht Marcel)

- matrix (--v, --h): läuft auf dem Odroid (FreeBSD), bestätigt.
- matrix-idle und rc.d-Skript: offen, auf FreeBSD nicht getestet.
- Offen: `vidcontrol -s` zum vt-Wechsel prüfen.
- Offen: Idle-Erkennung über atime von /dev/ttyv0 bis ttyv7 prüfen.
- Offen: freie vt für den Saver (Vorschlag: vt 12).
- Offen: Port-Maintainer-Adresse (jetzt noreply).
- Offen: `distinfo` nach dem Release mit `make makesum`.
