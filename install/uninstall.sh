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
# Remove XGS Silicon. A GUI left on a theme that is gone would draw OPNsense's stylesheets with a
# missing logo, so when one of the three is the GUI's theme, OPNsense's own takes its place first.
set -u
/usr/local/bin/php -r '
require_once "/usr/local/opnsense/mvc/script/load_phalcon.php";
$config = \OPNsense\Core\Config::getInstance();
$root = $config->object();
if (isset($root->theme) && in_array((string)$root->theme, ["xgs", "xgs-dark", "xgs-auto"], true)) {
    $root->theme = "opnsense";
    $config->save();
    echo "GUI theme: opnsense\n";
}
'
DST=/usr/local/opnsense/www/themes
rm -rf "${DST:?}/xgs" "${DST:?}/xgs-dark" "${DST:?}/xgs-auto"
echo "removed xgs, xgs-dark and xgs-auto"
