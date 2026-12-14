{
  a,
  den,
  inputs,
  ...
}:
{
  a.development = {
    agents = {
      includes = [
        (den.batteries.unfree [ "claude-code" ])
      ];

      homeManager =
        { pkgs, ... }:
        {
          imports = [ ./_agent ];

          nix-config.programs.agents.claude = {
            defaultProfile = ./_files/nono/profiles/claude-default.json;
            enable = true;
            package = pkgs.llm-agents.claude-code.override { disableTelemetry = true; };
            settingsJson = {
              defaultMode = "default";
              effortLevel = "high";
              model = "opus";
              permissions.deny = [
                # I don't even have these things.
                # Stop trying to use them, idiot.
                "Bash(python3 *)"
                "Bash(gh *)"
                "Bash(perl *)"

                "Bash(git commit *)"
                "Bash(git push *)"
                "Bash(gc *)"
                "Bash(gp *)"
                "Bash(nix profile *)"
                "Bash(* install)"
              ];
              theme = "auto";
              tui = "default";
            };
          };
        };
    };
    agents.nixpkgs-overlays = _: [ inputs.llm-agents.overlays.shared-nixpkgs ];
  };
  our.nix-config.includes = [ a.development.agents ];
}
