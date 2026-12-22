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
    # A den host for running in CI/CD.  We want to cache darwin packages, so this
    # needs to run on macos runners.  But the `linux-builder` builds a NixOS VM
    # image and that works locally because of rosetta.  The stock macos runner has
    # nothing that can do this.  So this is identical to the main system built but
    # has no `inputs.nix-rosetta-builder` configuration enabled.
    hemlock-ci.includes = [
      our.darwin-system
      our.nix-settings

      # Accept user aspect trees to forward to this host.
      (den.batteries.user-aspects { users = [ "daniel" ]; })
    ];
  };
}
