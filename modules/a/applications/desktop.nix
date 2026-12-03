{ a, ... }:
{
  a.application.desktop.darwin =
    {
      pkgs,
      ...
    }:
    let
      # All of the places I'm aware of where zoom leaves garbage after you uninstall it.
      zoom-bullshit = pkgs.writeShellScriptBin "fd-zoomware" ''
        ${pkgs.fd}/bin/fd '(us\.)?[z|Z]oom' -E '*Accessibility*' -E '*CommandLineTools*' --prune -td ~/Library /Library
        ${pkgs.fd}/bin/fd '(us\.)?[z|Z]oom' -E '*Accessibility*' -tf ~/Library /Library
      '';
    in
    {
      environment.systemPackages = [ zoom-bullshit ];
    };

  our.nix-config.includes = [ a.application.desktop ];
}
