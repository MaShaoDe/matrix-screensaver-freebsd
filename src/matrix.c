/*
 * matrix.c - Matrix Screensaver fuer FreeBSD (ncurses)
 * Copyright (c) FerienBSD aka Marcel Sauder
 * SPDX-License-Identifier: BSD-2-Clause
 *
 * Bauen:  cc -O2 -o matrix matrix.c -lncurses
 * Start:  matrix [--v | --h]
 *   --v   vertikaler Wasserfall (Standard)
 *   --h   horizontaler Wasserfall (von links nach rechts)
 * Beliebige Taste beendet.
 */
#include <curses.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

static const char glyphs[] =
    "0123456789abcdefghijklmnopqrstuvwxyz:.=*+-<>|/\\\"_^~#$%&";

static int rows, cols, lanes, len;
static int horiz;		/* 0 = vertikal, 1 = horizontal */
static char *ch;
static unsigned char *br;
static int *head, *spd, *cnt, *fade;

/* Bahn l, Position p entlang der Bahn */
#define CELL(l, p) (horiz ? (l) * cols + (p) : (p) * cols + (l))

static void
setup(void)
{
	free(ch); free(br); free(head); free(spd); free(cnt); free(fade);
	getmaxyx(stdscr, rows, cols);
	lanes = horiz ? rows : cols;
	len = horiz ? cols : rows;
	ch = calloc((size_t)rows * cols, 1);
	br = calloc((size_t)rows * cols, 1);
	head = malloc(sizeof(int) * lanes);
	spd = calloc(lanes, sizeof(int));
	cnt = calloc(lanes, sizeof(int));
	fade = calloc(lanes, sizeof(int));
	if (!ch || !br || !head || !spd || !cnt || !fade)
		exit(1);
	for (int l = 0; l < lanes; l++)
		head[l] = -1;
	erase();
}

static char
rnd_glyph(void)
{
	return glyphs[arc4random_uniform(sizeof(glyphs) - 1)];
}

static void
step(void)
{
	for (int l = 0; l < lanes; l++) {
		/* Spur ausblenden */
		for (int p = 0; p < len; p++) {
			unsigned char *b = &br[CELL(l, p)];
			if (*b > 0)
				*b = (*b > fade[l]) ? *b - fade[l] : 0;
		}
		/* Neuer Tropfen */
		if (head[l] < 0) {
			if (arc4random_uniform(horiz ? 15 : 40) == 0) {
				head[l] = 0;
				spd[l] = 1 + arc4random_uniform(3);
				fade[l] = 6 + arc4random_uniform(14);
				cnt[l] = 0;
			}
			continue;
		}
		if (++cnt[l] >= spd[l]) {
			cnt[l] = 0;
			ch[CELL(l, head[l])] = rnd_glyph();
			br[CELL(l, head[l])] = 255;
			if (++head[l] >= len)
				head[l] = -1;
		}
		/* Ein paar Zeichen in der Spur flackern lassen */
		if (arc4random_uniform(8) == 0) {
			int p = arc4random_uniform(len);
			if (br[CELL(l, p)] > 0)
				ch[CELL(l, p)] = rnd_glyph();
		}
	}
}

static void
draw(void)
{
	for (int y = 0; y < rows; y++) {
		for (int x = 0; x < cols; x++) {
			if (y == rows - 1 && x == cols - 1)
				continue;	/* curses-Eckenproblem */
			int l = horiz ? y : x;
			int p = horiz ? x : y;
			unsigned char b = br[CELL(l, p)];
			char c = b ? ch[CELL(l, p)] : ' ';
			int is_head = (head[l] > 0 && p == head[l] - 1);
			attr_t a;
			if (is_head || b > 170)
				a = COLOR_PAIR(1) | A_BOLD;
			else if (b > 60)
				a = COLOR_PAIR(1);
			else
				a = COLOR_PAIR(1) | A_DIM;
			attrset(a);
			mvaddch(y, x, (chtype)c);
		}
	}
	refresh();
}

int
main(int argc, char **argv)
{
	for (int i = 1; i < argc; i++) {
		if (strcmp(argv[i], "--h") == 0)
			horiz = 1;
		else if (strcmp(argv[i], "--v") == 0)
			horiz = 0;
		else {
			fprintf(stderr, "Aufruf: %s [--v | --h]\n", argv[0]);
			return 1;
		}
	}

	initscr();
	cbreak();
	noecho();
	curs_set(0);
	if (has_colors()) {
		start_color();
		use_default_colors();
		init_pair(1, COLOR_GREEN, -1);
	}
	timeout(50);
	setup();

	for (;;) {
		int k = getch();
		if (k == KEY_RESIZE) {
			endwin();
			refresh();
			setup();
		} else if (k != ERR) {
			break;
		}
		step();
		draw();
	}
	endwin();
	return 0;
}
