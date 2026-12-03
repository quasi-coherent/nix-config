{ a, ... }:
{
  a.trusted.gpg.homeManager =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.gnupg
        pkgs.pinentry-tty
      ];
    };

  our.nix-config.includes = [ a.trusted.gpg ];
}
