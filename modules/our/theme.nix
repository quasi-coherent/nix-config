{ inputs, ... }:
{
  # The stylix theme is automatically enabled where compatible.
  our.theme = {
    homeManager =
      { pkgs, ... }:
      {
        fonts.fontconfig.enable = true;
        home.packages = [
          pkgs.beedii
          pkgs.nerd-fonts.hasklug
        ];
        imports = [ inputs.stylix.homeModules.stylix ];
        stylix = {
          autoEnable = true;
          # We track master of both home-manager and stylix, so this is never
          # anything but a big red false alarm for the brief window of time
          # where home-manager is a new version but stylix is still doing this
          # check on the old version until someone replaces a string somewhere.
          enableReleaseChecks = false;
          base16Scheme = ./base16-scheme.yaml;
          enable = true;
          fonts = {
            emoji = {
              name = "Beedii Emoji";
              package = pkgs.beedii;
            };

            monospace = {
              name = "Hasklug Nerd Font Mono";
              package = pkgs.nerd-fonts.hasklug;
            };

            sansSerif = {
              name = "Hasklug Nerd Font";
              package = pkgs.nerd-fonts.hasklug;
            };

            serif = {
              name = "Hasklug Nerd Font";
              package = pkgs.nerd-fonts.hasklug;
            };

            sizes = {
              applications = 11;
              terminal = 11;
            };
          };
          opacity.popups = 0.5;
          polarity = "dark";
          # https://github.com/nix-community/stylix/issues/2526
          targets.rofi.enable = false;
        };
      };
  };
}
