{ a, ... }:
{
  a.programs.files.homeManager =
    { pkgs, ... }:
    let
      json-pretty = pkgs.writeShellScriptBin "json-pretty" "${pkgs.jq}/bin/jq '.'";
    in
    {
      home.packages = with pkgs; [
        cosign
        graphviz # graph file tools
        jless
        json-pretty
        minisign
        ouch # compression/decompression
        pandoc
        pandoc-imagine
        pandoc-ext-diagram
        pandoc-lua-filters
        snappy
        yq
      ];

      programs = {
        feh.enable = true; # image viewer/cataloguer
        jq.enable = true;
      };
    };

  our.nix-config.includes = [ a.programs.files ];
}
