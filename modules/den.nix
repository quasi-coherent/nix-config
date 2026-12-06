{
  lib,
  den,
  inputs,
  ...
}:
{
  imports = [
    (inputs.den.namespace "a" true)
    (inputs.den.namespace "our" false)
    (inputs.den.namespace "my" false)
    inputs.den.flakeModules.default
  ];

  den = {
    default = {
      includes = [
        den.batteries.define-user
        den.batteries.hostname
        den.batteries.inputs'
        den.batteries.self'
      ];
    };

    quirks = {
      aliases = {
        description = "Aliases to commands collected from aspects.";
      };
      # TODO(dmd): https://den.denful.dev/guides/quirk-recipes/#the-recipe-2
      nixpkgs-overlays = {
        description = "Overlays for nixpkgs collected from aspects.";
      };
    };

    schema.host.includes = [ den.batteries.user-aspects ];

    schema.user = {
      classes = lib.mkDefault [ "homeManager" ];
      includes = [ den.batteries.mutual-provider ];
    };
  };
}
