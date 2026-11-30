# SPDX-License-Identifier: MPL-2.0
#
# The overlay of the MkDocs theme.
#
# It is a file of its own, so that the root flake can publish the package and
# the overlay without importing the module (which imports `mkdocs-flake`, and
# that module declares the options of the documentation, which the root flake
# takes from `zensical-flake` instead).
{ version }:
final: _prev: {
  blueforest-mkdocs-theme = import ./theme.nix {
    inherit (final) lib;
    pkgs = final;
    inherit version;
  };
}
