# SPDX-License-Identifier: MPL-2.0
#
# The workflow that checks the repository.
_:
let
  common = import ./lib.nix;
in
{
  name = "CI";
  on = {
    push.branches = [
      "release-26.11"
      "master"
    ];
    pull_request.branches = [
      "release-26.11"
      "master"
    ];
  };
  jobs = {
    checks = {
      name = "Checks";
      runs-on = "ubuntu-latest";
      steps = [
        common.checkout
        common.installNix
        {
          name = "Run flake checks";

          # The root flake checks every application at once, because it
          # composes the module of every one of them.
          #
          # The flake is checked from the working tree, and not from the git
          # tree, so that the changes of the pull request are the ones that
          # are checked.
          run = "nix flake check --impure \"path:.\"";

          # The checks that build an editor are expensive, so they are only run
          # on purpose. The CI runs them anyway, because they are the ones that
          # prove that the theme is really installed.
          env = {
            BLUEFOREST_VSCODE_INTEGRATION_CHECK = "1";
            BLUEFOREST_NEOVIM_NIXVIM_CHECK = "1";
          };
        }
      ];
    };

    # The commits of the pull request have to follow the conventional
    # commits specification: the changelog of a release is generated out of
    # them, and a commit that does not follow the specification is one the
    # changelog cannot use.
    conventional = {
      name = "Conventional commits";
      runs-on = "ubuntu-latest";
      steps = [
        common.checkoutFull
        common.installNix
        {
          name = "Check the commit messages";
          run = ''
            # The commits of the pull request, or the commits of the push.
            if [ "''${{ github.event_name }}" = "pull_request" ]; then
              range="''${{ github.event.pull_request.base.sha }}..HEAD"
            else
              before="''${{ github.event.before }}"
              if [ "$before" = "0000000000000000000000000000000000000000" ]; then
                range="HEAD~1..HEAD"
              else
                range="$before..''${{ github.event.after }}"
              fi
            fi

            # The merge commits are ignored: a repository with a linear
            # history has none of them, and a merge commit says nothing
            # about the change it brings.
            nix run .#cog -- check --ignore-merge-commits "$range"
          '';
        }
      ];
    };

    # The gate of the merge. The repository is configured with it as a
    # required check, so that a pull request cannot be merged until the checks
    # pass.
    #
    # The job runs even when the checks fail, so that GitHub always has a
    # status to report: a required check that is never reported leaves the
    # pull request waiting for a status that never comes. The job states the
    # result of the checks it needs, and fails when they did not succeed.
    merge-gate = {
      name = "Merge gate";
      needs = [
        "checks"
        "conventional"
      ];
      "if" = "always()";
      runs-on = "ubuntu-latest";
      steps = [
        {
          name = "Check the result of the checks";
          run = ''
            if [ "''${{ needs.checks.result }}" != "success" ]; then
              echo "the checks did not pass: ''${{ needs.checks.result }}" >&2
              exit 1
            fi

            if [ "''${{ needs.conventional.result }}" != "success" ]; then
              echo "the commit messages did not pass: ''${{ needs.conventional.result }}" >&2
              exit 1
            fi
          '';
        }
      ];
    };
  };
}
