{
  my.shortcuts.homeManager =
    {
      config,
      lib,
      aliases,
      ...
    }:
    {
      programs = {
        nnn.bookmarks = {
          c = "${config.home.homeDirectory}/nix-config";
          d = "${config.home.homeDirectory}/dd";
          g = "${config.home.homeDirectory}/dd/git/hub";
        };

        zsh = {
          dirHashes = {
            cfg = "${config.home.homeDirectory}/nix-config";
            dd = "${config.home.homeDirectory}/dd";
            ghub = "${config.home.homeDirectory}/dd/git/hub";
            glab = "${config.home.homeDirectory}/dd/git/lab";
            vc = "${config.home.homeDirectory}/dd/git";
          };

          shellAliases = lib.mkMerge (
            [
              {
                cdc = "cd ~cfg";
                cdd = "cd ~dd";
                cdg = "cd ~vc";
                cdgh = "cd ~ghub";
                cdgl = "cd ~glab";
              }
            ]
            ++ aliases
          );
        };
      };

      xdg.userDirs.extraConfig.DD = "${config.home.homeDirectory}/dd";
    };
}
