{ username, ... }:

{
  programs.ssh.startAgent = false;

  home-manager.users.${username} = {
    services.ssh-agent.enable = true;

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
