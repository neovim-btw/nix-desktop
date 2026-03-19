let
  palette = {
    bg0_hard = "1d2021";
    bg0      = "282828";
    bg1      = "3c3836";
    bg2      = "504945";
    bg3      = "665c54";
    bg4      = "7c6f64";

    fg0      = "fbf1c7";
    fg1      = "ebdbb2";
    fg2      = "d5c4a1";
    fg3      = "bdae93";
    fg4      = "a89984";

    regular0 = "282828";
    regular1 = "c14a4a";
    regular2 = "6c782e";
    regular3 = "b47109";
    regular4 = "45707a";
    regular5 = "945e80";
    regular6 = "4c7a5d";
    regular7 = "a89984";

    bright0  = "928374";
    bright1  = "ea6962";
    bright2  = "a9b665";
    bright3  = "d8a657";
    bright4  = "7daea3";
    bright5  = "d3869b";
    bright6  = "89b482";
    bright7  = "ebdbb2";

    red      = "ea6962";
    green    = "a9b665";
    yellow   = "d8a657";
    blue     = "7daea3";
    purple   = "d3869b";
    aqua     = "89b482";
    orange   = "e78a4e";
    gray     = "928374";
  };

  withHash = builtins.mapAttrs (_: c: "#${c}") palette;
in {
  # Raw colors without # (for foot, waylock)
  raw = palette;

  # Colors with # prefix (for most apps)
  hex = withHash;

  # Semantic UI colors
  ui = with withHash; {
    bg = bg0_hard;
    fg = fg1;
    border = bg2;
    borderFocused = bg3;
    accent = yellow;
    urgent = red;
    success = green;
    warning = orange;
    error = red;
  };

  # Terminal 16-color palette
  terminal = {
    bg = palette.bg0_hard;
    fg = palette.fg1;
    colors = builtins.listToAttrs (
      (builtins.genList (i: { name = "regular${toString i}"; value = palette."regular${toString i}"; }) 8) ++
      (builtins.genList (i: { name = "bright${toString i}"; value = palette."bright${toString i}"; }) 8)
    );
  };
}
