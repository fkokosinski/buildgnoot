/*
 * Buildgnoot - Makefile extensions
 * Copyright (C) 2026 Filip Kokosiński
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

#include <string.h>
#include <ctype.h>
#include <gnumake.h>

int plugin_is_GPL_compatible;

char *bg_pkg_fmtprop(const char *nm, unsigned int argc, char **argv)
{
    const char *input = argv[0];
    char *output = gmk_alloc(strlen(input) + 1);
    char c;

    for (int i = 0; i < strlen(input) + 1; i++) {
        c = input[i];
        output[i] = (c == '-') ? '_' : (char)toupper(c);
    }

    return output;
}

int buildgnoot_gmk_setup(const gmk_floc *floc)
{
    gmk_add_function("bg-pkg-fmtprop", bg_pkg_fmtprop, 1, 1, 0);
    return 1;
}
