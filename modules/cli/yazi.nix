{ username, ... }:

{
  home-manager.users.${username}.programs.yazi = {
    enable = true;
    enableZshIntegration = true;

    theme.status = {
      mode_normal = { bg = "reset"; };
      mode_select = { bg = "reset"; };
      mode_unset = { bg = "reset"; };
    };
  };
}
