# SPDX-License-Identifier: MPL-2.0
#
# The BlueForest theme for MkDocs, as a flake-parts module.
#
# The root flake imports this module out of the tree of the repository, and
# publishes it for the consumers that want the theme of the application
# alone.
#
# The inputs of the application. The root flake binds them to the module and
# passes them as a static argument, so that the module does not depend on the
# inputs of the flake that imports it.
#
# The arguments of the module are the ones of the flake that imports it: the
# `inputs` below are the inputs of that flake, so that the packages of the
# application are built with the nixpkgs of the consumer.
{
  appInputs,
}:
{
  lib,
  inputs,
  self,
  ...
}:
let
  # The version of the packages of the application.
  #
  # A release of the repository is a tag of the form vMAJOR.MINOR.PATCH. A
  # package of the repository is never a release: it is a snapshot of the
  # commit it is built from, and it carries the revision of that commit. The
  # version of a release is the one of its tag, and it is the release
  # workflow that applies it.
  version =
    if self ? shortRev then
      "0.0.0+${self.shortRev}"
    else if self ? dirtyShortRev then
      "0.0.0+${lib.removeSuffix "-dirty" self.dirtyShortRev}.dirty"
    else
      "0.0.0";

  # The overlay of the application. It adds the theme to a nixpkgs instance,
  # and it leaves the programs of nixpkgs alone: the theme is a file of its
  # own, so that applying the overlay does not replace the MkDocs of a
  # configuration that does not want the theme.
  overlay = import ./nix/overlay.nix { inherit version; };
in
{
  # The module of mkdocs-flake, which declares the options of the
  # documentation. It is imported here, so that a consumer that imports only
  # this module gets a working MkDocs setup, and so that the hook of the
  # module below always has an option to extend.
  #
  # The mkdocs-flake of the consumer is the one to use when it has one: the
  # declaration of the options is then the one of the consumer, and the module
  # system imports it only once.
  imports = [
    (inputs.mkdocs-flake or appInputs.mkdocs-flake).flakeModules.default
  ];

  perSystem =
    {
      config,
      lib,
      options,
      system,
      ...
    }:
    let
      # The file of the module, which is the file of the defaults of its
      # options. A definition of one of the options that comes from another
      # file is a consumer that sets it, and the option is deprecated.
      moduleFile = __curPos.file;

      # The options of the module are deprecated, but they still work: they
      # warn when a consumer sets them, and they point at the Zensical theme.
      deprecated =
        old: new: value:
        let
          # A definition of one of the options that comes from a file other than
          # the one of the module is a consumer that sets it. The file of the
          # module carries the location of the `perSystem` option appended, so
          # the comparison is a prefix one.
          files = map toString (lib.getAttrFromPath old options).files;
          set = !(lib.length files == 1 && lib.hasPrefix (toString moduleFile) (builtins.head files));
        in
        lib.warnIf set
          "the option `${lib.concatStringsSep "." old}' is deprecated and will be removed in a later version, use `${lib.concatStringsSep "." new}' instead"
          value;

      # The nixpkgs instance of the application. The theme is built with the
      # overlaid nixpkgs.
      pkgs = import inputs.nixpkgs {
        inherit system;
        overlays = [ overlay ];
      };

      theme = pkgs.blueforest-mkdocs-theme;

      # The theme of the repository.
      source = ./themes/blueforest.css;
    in
    {
      options.blueforest-theme.mkdocs = {
        # The option is enabled by default: the stylesheet of the theme is
        # part of the documentation of the repository, and a consumer that
        # does not want it turns it off.
        #
        # Deprecated: the MkDocs theme is kept for compatibility and will be
        # removed in a later version. Use the Zensical theme instead.
        enable = lib.mkEnableOption "the stylesheet of the theme in the sources of the documentation" // {
          default = true;
          apply =
            deprecated
              [ "blueforest-theme" "mkdocs" "enable" ]
              [ "blueforest-theme" "zensical" "enable" ];
        };

        docsDir = lib.mkOption {
          type = lib.types.str;
          default = "docs";
          description = "The directory of the sources of the documentation, relative to the root of the project. Deprecated: use `blueforest-theme.zensical.docsDir` instead.";
          apply =
            deprecated
              [ "blueforest-theme" "mkdocs" "docsDir" ]
              [ "blueforest-theme" "zensical" "docsDir" ];
        };

        path = lib.mkOption {
          type = lib.types.str;
          default = "assets/stylesheets/blueforest.css";
          description = "The path of the stylesheet inside the sources of the documentation. Deprecated: use `blueforest-theme.zensical.path` instead.";
          apply = deprecated [ "blueforest-theme" "mkdocs" "path" ] [ "blueforest-theme" "zensical" "path" ];
        };

        preBuildHook = lib.mkOption {
          type = lib.types.lines;
          readOnly = true;
          description = "The hook that installs the stylesheet in the sources of the documentation. Deprecated: use `blueforest-theme.zensical.preBuildHook` instead.";
          apply =
            deprecated
              [ "blueforest-theme" "mkdocs" "preBuildHook" ]
              [ "blueforest-theme" "zensical" "preBuildHook" ];
          default = ''
            # The sources of the site are copied into the build directory
            # with the permissions they have in the store, and the store is
            # read-only. The stylesheet is written into one of those
            # directories, so the sources are made writable first.
            chmod -R u+w ${config.blueforest-theme.mkdocs.docsDir} 2>/dev/null || true
            rm -f ${config.blueforest-theme.mkdocs.docsDir}/${config.blueforest-theme.mkdocs.path}
            install -Dm644 ${config.packages.blueforest-mkdocs-theme}/blueforest.css \
              ${config.blueforest-theme.mkdocs.docsDir}/${config.blueforest-theme.mkdocs.path}
          '';
        };
      };

      config = {
        packages.blueforest-mkdocs-theme = theme;

        checks = {
          # The stylesheet of the package is the stylesheet of the
          # repository, and it only recolours the dark scheme.
          mkdocs-theme = import ./nix/checks/theme.nix {
            inherit pkgs theme source;
          };

          # The hook of the module puts the stylesheet in the sources of a
          # site built the way mkdocs-flake builds one.
          mkdocs-render = import ./nix/checks/render.nix {
            inherit pkgs theme;
            mkdocs = config.documentation.mkdocs-package;
            preBuildHook = config.blueforest-theme.mkdocs.preBuildHook;
          };
        };

        # The hook of the module runs before `mkdocs build`, after mkdocs-flake
        # has copied the sources of the site into the build directory. It is
        # appended to the hook of the consumer, so that both of them run.
        documentation.mkdocs-preBuildHook = lib.mkAfter (
          if config.blueforest-theme.mkdocs.enable then config.blueforest-theme.mkdocs.preBuildHook else ""
        );
      };
    };

  flake.overlays.mkdocs = overlay;
}
