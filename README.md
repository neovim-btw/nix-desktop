steps to reproduce: 
1. clone to an arbitrary place on your nixos system
2. copy hardware-configuration.nix from /etc/nixos
3. ask me for keys.txt

command to rebuild: cp nix-desktop && run0 nixos-rebuild switch --flake

command to update: nix flake update

command to create sops-nix key dir: run0 mkdir -p /var/lib/sops-nix
