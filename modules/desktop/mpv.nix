{ config, pkgs, lib, username, ... }:

let
  cfg = config.roles.desktop;
in
{
  config = lib.mkIf cfg {
    home-manager.users.${username} = {
    programs.mpv = {
      enable = true;
      config = {
        "save-position-on-quit" = true;
        "autocreate-playlist" = "filter";
        "directory-filter-types" = "audio,video";
        "autoload-files" = true;
        slang = "ru,rus";
        alang = "en,eng";
        "video-sync" = "display-resample";
        profile = "high-quality";
        vo = "gpu-next";
        scale = "ewa_lanczossharp";
        cscale = "ewa_lanczossharp";
        dscale = "mitchell";
        "correct-downscaling" = true;
        "linear-downscaling" = true;
        "sigmoid-upscaling" = true;
        "dither-depth" = "auto";
        dither = "fruit";
        interpolation = true;
        tscale = "oversample";
        hwdec = "auto";
        "audio-file-auto" = "fuzzy";
        "audio-pitch-correction" = true;
        cache = true;
        "demuxer-max-bytes" = "150M";
        "demuxer-readahead-secs" = "20";
      };
    };
  };
  };
}
