{
  pkgs,
  ...
}:
{
  imports = [ ./claude.nix ];

  home.packages = with pkgs.llm-agents; [
    ax
    nono
    rtk
    workmux
  ];

  xdg.configFile.nono = {
    recursive = true;
    source = ../_files/nono;
  };
}
