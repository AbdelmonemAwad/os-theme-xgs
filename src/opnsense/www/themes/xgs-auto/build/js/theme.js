/*
 * XGS Silicon, automatic: the light theme or the dark one, as the browser's own setting says, and
 * again whenever that setting changes. OPNsense's opnsense-auto, with this theme's names; the rest
 * of xgs-auto (css, fonts, images) is the light theme's, linked at install.
 *
 * Copyright (c) Deciso B.V. - OPNsense's theme switcher, BSD-2-Clause (LICENSE beside this directory).
 */
(function() {
    function getThemeName() {
        return window.matchMedia('(prefers-color-scheme: dark)').matches ? 'xgs-dark' : 'xgs';
    }

    /*
     * Four sheets the dark theme has of its own and the light one has not: OPNsense's own serve it. A
     * page asks for a theme's copy only where the theme it is built for has one, and xgs-auto's css is
     * the light theme's, so in the dark these four stayed OPNsense's, made for white: an empty choice
     * ("Categories", over the firewall's rules) read at 1.8 to 1.
     */
    const dark_own = /\/ui\/(?:themes\/xgs-dark\/build\/)?css\/((?:bootstrap-select|dns-overview|jquery\.bootgrid|nv\.d3)(?:\.rtl)?\.css)/;

    function sheetFor(href, theme_name) {
        const own = href.match(dark_own);
        if (own) {
            return href.replace(dark_own, (theme_name === 'xgs-dark' ? '/ui/themes/xgs-dark/build/css/' : '/ui/css/') + own[1]);
        }
        return href.replace(/\/ui\/themes\/[^\/]+\//, '/ui/themes/' + theme_name + '/');
    }

    function switchLinks(theme_name) {
        let links = document.getElementsByTagName('link');
        for (let i = 0; i < links.length; i++) {
            if (links[i].href) {
                const href = sheetFor(links[i].href, theme_name);
                if (href !== links[i].href) {
                    links[i].href = href;
                }
            }
        }
    }

    function switchImages(theme_name) {
        let imgs = document.getElementsByTagName('img');
        for (let i = 0; i < imgs.length; i++) {
            if (imgs[i].src && imgs[i].src.indexOf('/ui/themes/') !== -1) {
                imgs[i].src = imgs[i].src.replace(/\/ui\/themes\/[^\/]+\//, '/ui/themes/' + theme_name + '/');
            }
        }
    }

    /*
     * The older pages' script (hook_stacked_form_tables) reads the colour of a table's stripes once, as the
     * page is built, and paints the rows with it again at each resize: a page left open while the setting
     * changed kept the stripes of the look before, dark rows under the light look's dark words. It is given
     * the stripe by its name, which each of the two looks has for itself.
     */
    function switchStripes() {
        if (!window.jQuery) {
            return;
        }
        window.jQuery('table').each(function() {
            const table = window.jQuery(this);
            if (table.data('stripe-color') !== undefined) {
                table.data('stripe-color', 'var(--xgs-stripe)');
            }
        });
    }

    function themeSwitcher() {
        let theme_name = getThemeName();
        switchLinks(theme_name);
        switchImages(theme_name);
        switchStripes();
        window.dispatchEvent(new Event('resize'));
    }

    if (window.matchMedia) {
        /* write out during <head/> construction */
        document.write(
            '<style>html{visibility:hidden}</style>'
        );
        switchLinks(getThemeName());

        document.addEventListener('DOMContentLoaded', function() {
            let theme_name = getThemeName();
            switchLinks(theme_name);
            switchImages(theme_name);
            window.dispatchEvent(new Event('resize'));
        });
        window.addEventListener("load", () => {
            document.querySelector("html").style.visibility = "visible";
        });

        window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', themeSwitcher);
    }
})();
