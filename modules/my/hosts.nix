{ den, our, ... }:
{
  den.aspects = {
    hemlock.includes = [
      our.darwin-system
      our.linux-builder
      our.nix-settings

      # Accept user aspect trees to forward to this host.
      (den.batteries.user-aspects { users = [ "daniel" ]; })
    ];
    # Darwin config to build in CI/CD.
    ci-darwin.includes = [
      our.darwin-system
      our.nix-settings
    ];
  };
}
