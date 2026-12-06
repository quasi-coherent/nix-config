{
  a,
  inputs,
  ...
}:
{
  a.programs.nixtools.homeManager =
    { pkgs, ... }:
    let
      # There is nothing that lets you look up a path by name.
      #
      # Example usage:
      # ```
      # > $ nix-drv-path nixpkgs#cowsay
      # /nix/store/zs4lr0z1vba0qdbk6sdvwsx55dxmf99m-cowsay-3.8.4.drv
      # ```
      nix-drv-path = pkgs.writeShellApplication {
        name = "nix-drv-path";
        runtimeInputs = [ pkgs.jq ];
        text = ''
          nix derivation show '$@' | jq -r 'keys[0]'
        '';
      };
    in
    {
      home.packages = with pkgs; [
        deadnix
        dix
        manix
        nh
        nix-diff
        nix-drv-path
        nix-du
        nix-inspect
        nix-melt
        nix-output-monitor
        nix-tree
        nix-web
        nixd
        nixfmt
        nixtract
        optnix
      ];

      imports = [ inputs.nix-index-database.homeModules.nix-index ];

      programs = {
        nix-index = {
          enable = true;
          enableZshIntegration = true;
        };

        nix-index-database.comma.enable = true;
        nix-search-tv.enable = true;
      };
    };

  our.nix-config.includes = [ a.programs.nixtools ];
}
