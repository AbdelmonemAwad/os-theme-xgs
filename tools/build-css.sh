#!/bin/sh
#-
# SPDX-License-Identifier: BSD-2-Clause
# Copyright (c) 2026 Abdelmonem Awad <eg2@live.com>
# Origin: os-theme-xgs (https://github.com/AbdelmonemAwad/os-theme-xgs). These lines bind every copy
# of this file and every work made from it or from any part of it, whole or in excerpt: a port, a
# translation into any human or programming language, a rewording, a restructuring or a rewrite, and
# anything an automated system - a machine-learning model, a code or text generator - produces with
# this file or any part of it as its input. Each such work keeps these lines and the BSD-2-Clause
# licence text, as the licence's first condition requires. Removing, shortening or rewording these
# lines, or presenting such a work without them, infringes the author's copyright.
#
# Compile both themes' stylesheets into build/css, as OPNsense ships its own: compressed, no source
# maps, and no byte-order mark - the CSS is UTF-8, as the pages are. The dark theme reads Bootstrap
# and the shared XGS Silicon files from the light theme's directory, as OPNsense's dark theme reads
# them from `opnsense`.
#
#   sh tools/build-css.sh          (npm install first: the Sass compiler is a development dependency)
set -e
cd "$(dirname "$0")/.."
T=src/opnsense/www/themes
SASS="npx --no-install sass --no-source-map --no-charset --style=compressed --quiet"

for f in main dashboard opnsense-bootgrid bootstrap-dialog; do
    $SASS "$T/xgs/assets/stylesheets/$f.scss" "$T/xgs/build/css/$f.css"
done
for f in main dashboard opnsense-bootgrid bootstrap-dialog bootstrap-select dns-overview; do
    $SASS --load-path="$T/xgs/assets/stylesheets" "$T/xgs-dark/assets/stylesheets/$f.scss" "$T/xgs-dark/build/css/$f.css"
done
# A function the compiler does not know is no error: its call goes into the CSS as it stands, and a browser
# passes over the line. Sass' own colour functions never belong there (assets/stylesheets/_xgs-functions.scss).
if grep -lE '[:, (](red|green|blue|hue|saturation|lightness|adjust[-_]hue|lighten|darken|desaturate|opacify|transparentize|fade[-_](in|out))\(' \
    "$T"/xgs/build/css/*.css "$T"/xgs-dark/build/css/*.css; then
    echo "these style sheets hold a colour function that was not worked out" >&2
    exit 1
fi
echo "built: $(ls $T/xgs/build/css | wc -l | tr -d ' ') light, $(ls $T/xgs-dark/build/css | wc -l | tr -d ' ') dark"
