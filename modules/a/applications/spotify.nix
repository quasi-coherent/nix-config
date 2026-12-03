{
  a,
  den,
  inputs,
  ...
}:
{
  a.disabled.spotify = {
    includes = [
      (den.batteries.unfree [
        "spotify"
        "spicetify-nix"
      ])
    ];

    homeManager =
      {
        lib,
        host,
        inputs',
        ...
      }:
      let
        spiceExts = inputs'.spicetify-nix.legacyPackages.extensions;
      in
      {
        imports = [ inputs.spicetify-nix.homeManagerModules.spicetify ];

        programs.spicetify = {
          enable = true;

          enabledExtensions = with spiceExts; [
            betterGenres
            groupSession
            history
            loopyLoop
            playlistIntersection
            shuffle
            songStats
            skipStats
            wikify
          ];
        };
      }
      // lib.optionalAttrs (host.class == "darwin") {
        # Finally (someone) figured this out...  Every time I'd quit, everything
        # would get reset until the next activation.  What's happening is that
        # the built-in Spotify updater `sp_relauncher` replaces the patched
        # version every time you quit and reopen the app.
        # The following blocks the updater by creating the folder Spotify would
        # use for the update and then locking it with `chflags uchg`, so Spotify
        # can't save new versions. See --
        # https://github.com/NixOS/nixpkgs/issues/404502#issuecomment-3304356653
        home.activation.disableSpotifyUpdates = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          SPOTIFY_UPDATE_DIR=~/Library/Application\ Support/Spotify/PersistentCache/Update
          if ! /usr/bin/stat -f "%Sf" "$SPOTIFY_UPDATE_DIR" 2>/dev/null | grep -q uchg; then
            rm -rf "$SPOTIFY_UPDATE_DIR"
            mkdir -p "$SPOTIFY_UPDATE_DIR"
            /usr/bin/chflags uchg "$SPOTIFY_UPDATE_DIR"
          fi
        '';
      };
  };

  our.nix-config.includes = [ a.disabled.spotify ];
}
