{ lib, ... }:
{
  imports =
    # Core modules (always loaded)
    map (f: ./core/${f}) (builtins.filter (f: lib.hasSuffix ".nix" f)
      (builtins.attrNames (builtins.readDir ./core)))
    ++
    # CLI modules (always loaded)
    map (f: ./cli/${f}) (builtins.filter (f: lib.hasSuffix ".nix" f)
      (builtins.attrNames (builtins.readDir ./cli)))
    ++
    # Role-based module directories
    [ ./desktop ./gaming ./server ./work ];
}
