{ username, ... }:

{
  programs.ssh.startAgent = true;

  home-manager.users.${username} = {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      matchBlocks = {
        "*" = {
          addKeysToAgent = "yes";
          extraOptions = {
            IdentityFile = "~/.ssh/id_ed25519";
            StrictHostKeyChecking = "accept-new";
            UserKnownHostsFile = "~/.ssh/known_hosts";
          };
        };
      };
    };
  };
}
