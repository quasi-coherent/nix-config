{ a, ... }:
{
  a.virtualization.colima.homeManager.services.colima.enable = true;
  our.nix-config.includes = [ a.virtualization.colima ];
}
