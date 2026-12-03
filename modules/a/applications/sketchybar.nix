{ a, ... }:
{
  a.applications.sketchybar.homeManager.sketchybar.enable = false;
  # This is such a nightmare and I give up.
  # https://github.com/FelixKratz/SketchyBar/issues/553
  our.disabled.includes = [ a.applications.sketchybar ];
}
