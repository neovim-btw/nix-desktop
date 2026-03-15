{ username, ... }:

{
  documentation.nixos.enable = false;

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/${username}/nix/nix-desktop";
  };

  nix.settings = {
    auto-optimise-store = true;
    max-jobs = "auto";
    experimental-features = [ "nix-command" "flakes" ];
    substituters = [ "https://cache.nestor.dns.navy" ];
    trusted-public-keys = [ "heimdall:KTW8Z8exzNRwu4jx58Cx3Ph4Ho+zah9YUqMFm/nbwms=" ];
  };

  system.stateVersion = "25.11";
}
