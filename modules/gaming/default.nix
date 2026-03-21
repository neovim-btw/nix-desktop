{ lib, ... }:
{
  options.roles.gaming = lib.mkEnableOption "gaming (Steam, emulators, gamemode)";

  imports = [ ./gaming.nix ];
}
