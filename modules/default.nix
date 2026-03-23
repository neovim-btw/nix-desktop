{ lib, ... }:
{
  imports =
    map (f: ./core/${f}) (builtins.filter (f: lib.hasSuffix ".nix" f)
      (builtins.attrNames (builtins.readDir ./core)))
    ++
    map (f: ./cli/${f}) (builtins.filter (f: lib.hasSuffix ".nix" f)
      (builtins.attrNames (builtins.readDir ./cli)))
    ++
    [ ./desktop ./gaming ./server ./work ];
}
