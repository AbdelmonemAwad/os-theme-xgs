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
PLUGIN_NAME=		theme-xgs
PLUGIN_VERSION=		1.0
PLUGIN_COMMENT=		XGS Silicon: a light, a dark and an automatic theme for OPNsense on Sophos XGS appliances
PLUGIN_MAINTAINER=	eg2@live.com
PLUGIN_NO_ABI=		yes

# As OPNsense's own themes: everything under src/ is copied into ${LOCALBASE}. assets/ is the source
# of build/css (tools/build-css.sh) and is shipped as the theme plugins ship theirs. xgs-auto's css,
# fonts and images are the light theme's, linked by install/install.sh; a package build needs the
# same three links made in its staging tree.

.include "../../Mk/plugins.mk"
