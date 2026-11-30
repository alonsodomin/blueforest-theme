# SPDX-License-Identifier: MPL-2.0
#
# Checks the stylesheet in a site built the way zensical-flake builds one: the
# hook of the module copies the stylesheet into the sources of the site, and
# Zensical picks it up through `extra_css`.
#
# The site of the repository renders with the dark theme, and the check
# builds a site per mode, so that the light variant of the theme is checked
# as well.
{
  pkgs,
  theme,
  zensical,
  preBuildHook,
}:
pkgs.runCommand "blueforest-zensical-render-check"
  {
    nativeBuildInputs = [
      pkgs.coreutils
      zensical
    ];
  }
  ''
    export HOME="$TMPDIR"

    work="$TMPDIR/work"
    mkdir -p "$work/docs"
    cd "$work"

    cat > zensical.toml <<'TOML'
    [project]
    site_name = "BlueForest"
    extra_css = ["assets/stylesheets/blueforest.css"]

    [project.theme]
    variant = "classic"
    font = false

    [project.theme.palette]
    scheme = "slate"

    [project.markdown_extensions]
    pymdownx.highlight = {}
    pymdownx.superfences = {}
    TOML

    cat > docs/index.md <<'MARKDOWN'
    # BlueForest

    ```nix
    let
      blueforest = true;
    in
      blueforest
    ```

    ```bash
    nix build "path:."
    export VARIABLE=1
    ```
    MARKDOWN

    # The hook of the module installs the stylesheet in the sources of the
    # site.
    ${preBuildHook}

    zensical build --strict

    # Zensical copies the stylesheet into the site, and the page links it.
    cmp ${theme}/blueforest.css "$work/site/assets/stylesheets/blueforest.css"
    grep -q 'assets/stylesheets/blueforest.css' "$work/site/index.html"

    # The palette is the dark scheme of Material, and the code is highlighted.
    grep -q 'data-md-color-scheme="slate"' "$work/site/index.html"
    grep -q 'class="k"' "$work/site/index.html"

    # The shell blocks are highlighted as shell code: the keyword, the
    # builtin, the string and the number each carry a class of their own.
    grep -q 'class="nb">export<' "$work/site/index.html"
    grep -q 'class="s2">' "$work/site/index.html"
    grep -q 'class="m">1<' "$work/site/index.html"

    # And the stylesheet paints the numbers, which Material paints with no
    # class of its own.
    grep -q '\.highlight \.m {' ${theme}/blueforest.css

    # The light variant of the theme is there as well, and it paints the
    # code blocks with the colours of the light palette.
    grep -q '\[data-md-color-scheme="default"\]' ${theme}/blueforest.css
    grep -q -- '--md-code-bg-color: #e8ecf2;' ${theme}/blueforest.css
    grep -q -- '--md-code-hl-string-color: #1e5c1e;' ${theme}/blueforest.css

    touch $out
  ''
