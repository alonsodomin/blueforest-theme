# Documentation

The documentation of the repository is a site built with
[Zensical](https://zensical.org/) and
[Material](https://squidfunk.github.io/mkdocs-material/). Its sources are the
Markdown files under `docs/`, and its configuration is `zensical.toml` at the
root of the repository.

The development shell has two commands for it:

| Command | What it does |
| --- | --- |
| `generate-docs` | Generates the site under the data directory of the project |
| `docs` | Renders the site and serves it locally, rendering it again on every change |

## Generating the site

`generate-docs` runs `zensical build` and writes the site under the data
directory of the project:

```bash
generate-docs
```

The data directory is the one the development shell exports as
`PRJ_DATA_DIR`, which is `.data` by default. The site is therefore written to
`.data/site`. The directory is ignored by git, so the generated site never ends
up in a commit.

The site is built in strict mode, like the `documentation` check of the
repository: a broken link, a page that is missing from the navigation, or a
warning of Zensical fails the build.

## Serving the site

`docs` renders the site and serves it locally, so that it can be browsed at
<http://localhost:8000/>:

```bash
docs
```

It watches the sources of the site and the configuration of Zensical, it
renders the site again on every change, and it reloads the browser of the
reader. This is the command to use while writing the documentation.

## The checks

The `documentation` check of the repository builds the site the way the
documentation workflow builds it, and it fails when the site cannot be built.
The check is part of `nix flake check`.

The site of the repository is published at
<https://alonsodomin.github.io/blueforest-theme/>, and the documentation
workflow builds it and deploys it on every push to `release-26.11`. See
[Workflows](workflows.md) for the details.

See [Development](development.md) for the rest of the development shell.
