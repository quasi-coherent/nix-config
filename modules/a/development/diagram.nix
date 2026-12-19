{ a, ... }:
{
  a.development.diagram.homeManager = { pkgs, ... }: {
    home.packages = [
      pkgs.drawio
    ];
  };

  our.nix-config.includes = [ a.development.diagram ];
}
