{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) types mkOption;

  cfg = config.nix-config.programs.agents.claude;
in
{
  options.nix-config.programs.agents.claude = {
    enable = lib.mkEnableOption "claude";

    package = mkOption {
      default = pkgs.llm-agents.claude-code;
      description = "The `claude-code` package.";
      type = types.package;
    };

    defaultProfile = mkOption {
      default = "nolabs-ai/claude";
      description = "The profile chosen by default.";
      type = with types; either str path;
    };

    profiles = mkOption {
      default = [ ];
      description = "List of profiles to associate.";
      type = with types; listOf path;
    };

    runCommand = mkOption {
      default = "claudee";
      readOnly = true;
      type = types.str;
    };

    settingsJson = mkOption {
      default = { };
      description = "~/.claude/settings.json";
      type = types.attrs;
    };
  };

  config =
    let
      claudee = mkWrapped {
        inherit (cfg)
          package
          runCommand
          defaultProfile
          profiles
          ;
      };
      mkWrapped = pkgs.callPackage ./mkWrapped.nix { };
      settingsJson = pkgs.writeText "settings.json" (builtins.toJSON cfg.settingsJson);
    in
    lib.mkIf cfg.enable {
      home = {
        file.".claude/settings.json".source = settingsJson;
        packages = [
          cfg.package
          claudee
        ];
      };
    };
}
