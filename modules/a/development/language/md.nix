{ a, ... }:
{
  a.markdown = {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          glow
          marksman
        ];
      };
    aliases = [ { glow = "glow --pager"; } ];
  };
  our.nix-config.includes = [ a.markdown ];
}
