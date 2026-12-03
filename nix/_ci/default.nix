{ inputs, ... }:
{
  imports = [
    inputs.github-actions.flakeModules.default
  ];

  perSystem =
    {
      config,
      pkgs,
      ...
    }:
    {
      githubActions = {
        inherit (import ./workflows.nix { }) workflows;
        inherit (import ./actions.nix { }) actions;
        enable = true;
      };

      packages = {
        dot-github =
          pkgs.runCommand "dot-github"
            {
              nativeBuildInputs = [ pkgs.coreutils ];
            }
            ''
              mkdir -p $out/.github/actions
              mkdir -p $out/.github/workflows
              cp -R --no-preserve=mode ${config.githubActions.actionsDir}/* $out/.github/actions/
              cp -R --no-preserve=mode ${config.githubActions.workflowsDir}/* $out/.github/workflows/
            '';

        gh-flake-update = pkgs.callPackage ./_pkgs/gh-flake-update.nix { };
      };
    };
}
