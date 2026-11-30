# BlueForest theme for Zensical

The theme is a stylesheet for [Zensical](https://zensical.org/), with
[Material](https://squidfunk.github.io/mkdocs-material/). The name of the file
is `blueforest.css`.

It recolours the code blocks of the site: the background, the foreground, and
the colours of the tokens of the syntax highlighting. The theme follows the
palette of BlueForest, the one of the other applications of this repository.

The stylesheet has a variant per mode: the dark scheme of Material gets the
dark palette, and the light scheme gets the light one. The rest of the site
keeps the palette of Material, which is the one the site is readable with.

## How Zensical reads the theme

Zensical reads the stylesheets of a site from its `extra_css` option, and it
copies them into the site it builds:

```yaml
extra_css:
  - assets/stylesheets/blueforest.css
```

The path is relative to the directory of the sources of the site, which is the
`docs_dir` of the project, `docs` by default. The file therefore has to be at
`docs/assets/stylesheets/blueforest.css`.

## Install with Nix

The theme is part of the documentation of a project, and the module of this
repository installs it in the sources of the site before Zensical builds it.

The module needs [zensical-flake](https://github.com/applicative-systems/zensical-flake),
which is the module that builds a documentation site with Nix. The module of
this repository imports it, so a consumer that imports the module needs no
`zensical-flake` input of its own.

It is not part of `flakeModules.default` of the repository, because the module
of zensical-flake declares arguments, and a module that declares arguments can
only be imported once per flake. `flakeModules.zensical` is the way to get it.

A project that uses flake-parts imports the module of this repository:

```nix
{
  inputs.blueforest.url = "github:alonsodomin/blueforest-theme";

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } (
      {
        imports = [ inputs.blueforest.flakeModules.zensical ];

        perSystem = { ... }: {
          # The sources of the site, and where they are.
          documentation = {
            root = ./.;
            strict = true;
          };
        };
      }
    );
}
```

The site is then the `documentation` package of the flake:

```bash
nix build .#documentation
```

The options of the module are `blueforest-theme.zensical.*`, and they are set in
the `perSystem` of the flake, next to the options of the documentation:

```nix
perSystem = { ... }: {
  blueforest-theme.zensical.enable = true;
};
```

| Option | Default | Description |
| --- | --- | --- |
| `blueforest-theme.zensical.enable` | `true` | Whether to install the stylesheet in the sources of the site |
| `blueforest-theme.zensical.docsDir` | `"docs"` | The directory of the sources of the site, relative to the root of the project |
| `blueforest-theme.zensical.path` | `"assets/stylesheets/blueforest.css"` | The path of the stylesheet inside the sources of the site |

The hook that installs the stylesheet is appended to the hook of the consumer,
so a project that needs to prepare the sources of the site keeps working:

```nix
perSystem = { ... }: {
  documentation.preBuildHook = ''
    mkdir -p docs/static
  '';
};
```

A project that does not use flake-parts takes the package of the theme and
the package of Zensical, and installs the stylesheet in the sources of the site
itself:

```nix
{
  inputs.blueforest.url = "github:alonsodomin/blueforest-theme";
  inputs.zensical-flake.url = "github:applicative-systems/zensical-flake";

  outputs =
    { nixpkgs, blueforest, zensical-flake, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      packages.${system}.documentation = pkgs.runCommand "my-docs" { } ''
        cp -rL ${./docs} docs
        chmod -R u+w docs
        cp ${./zensical.toml} ./zensical.toml

        install -Dm644 ${blueforest.packages.${system}.blueforest-zensical-theme}/blueforest.css \
          docs/assets/stylesheets/blueforest.css

        ${zensical-flake.packages.${system}.zensical}/bin/zensical build --strict
        mv site $out
      '';
    };
}
```

The package of the theme is `blueforest.packages.<system>.blueforest-zensical-theme`,
and it carries the stylesheet at its root:

```text
blueforest.css
share/doc/blueforest/NOTICE.md
share/doc/blueforest/LICENSE
```

## Manual install

Download `blueforest-zensical-theme-<version>.tar.gz` from the
[GitHub releases](https://github.com/alonsodomin/blueforest-theme/releases).
The archive carries the stylesheet and the changelog of the application:

```text
CHANGELOG.txt
blueforest.css
```

Put the stylesheet in the sources of the site, where `extra_css` points at it:

```bash
mkdir -p docs/assets/stylesheets
tar -xzf blueforest-zensical-theme-<version>.tar.gz -O blueforest.css \
  > docs/assets/stylesheets/blueforest.css
```

The path has to be the one of the `extra_css` option of `zensical.toml`, and
the file has to be inside the `docs_dir` of the project: Zensical only copies
the files that are inside it.

## The stylesheet is ignored when it is missing

Zensical ignores a stylesheet it cannot read, and it does so silently: the site
is built without it. If the code blocks do not look right, check that the file
is at the path of `extra_css`, that it is inside the `docs_dir` of the project,
and that the site is built with the classic variant of the theme: the theme
only recolours the classic one.
