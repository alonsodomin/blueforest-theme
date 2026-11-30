#!/usr/bin/env bash
# SPDX-License-Identifier: MPL-2.0
#
# Builds and serves the documentation of the repository.
#
#   docs.sh generate   generates the site under the data directory of the
#                      project
#   docs.sh docs       renders the site with Zensical and serves it locally,
#                      rendering it again whenever a source changes
#
# The site is generated with the zensical of the documentation module, which
# carries the theme of Material that the site of the repository uses.

set -euo pipefail

repo_root="$(git rev-parse --show-toplevel 2>/dev/null || true)"
if [ -z "$repo_root" ]; then
	printf '\nError: not a git repository.\n' >&2
	exit 1
fi

cd "$repo_root"

# The directory the site is generated in. The development shell sets it to the
# data directory of the project, which is `.data` by default.
data_dir="${PRJ_DATA_DIR:-$repo_root/.data}"
site_dir="$data_dir/site"

require() {
	command -v "$1" >/dev/null 2>&1 || {
		printf '\nError: missing required program: %s\n' "$1" >&2
		exit 1
	}
}

usage() {
	printf 'Usage: %s {generate|docs}\n\n' "$(basename "$0")"
	printf '  generate   generate the site under %s\n' "$site_dir"
	printf '  docs       render the site and serve it locally, watching for changes\n'
}

require zensical

case "${1:-}" in
-h | --help)
	usage
	exit 0
	;;
generate)
	shift
	# Zensical writes the site and its cache next to the configuration, so the
	# site is built in the working tree and moved to the data directory.
	zensical build --strict "$@"
	rm -rf "$site_dir"
	mkdir -p "$data_dir"
	mv site "$site_dir"
	;;
docs)
	shift
	exec zensical serve "$@"
	;;
*)
	usage >&2
	exit 1
	;;
esac
