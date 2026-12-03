{ a, ... }:
{
  a.trusted.hardware.homeManager = { pkgs, ... }: {
    home.packages = [
      pkgs.yubikey-manager
    ];
  };

  our.nix-config.includes = [ a.trusted.hardware ];
}
