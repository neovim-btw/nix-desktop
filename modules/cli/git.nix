{ username, ... }:

{
  home-manager.users.${username} = {
    programs.gitui.enable = true;

    programs.git = {
      enable = true;
      settings.user.name = "npilosov";
      settings.user.email = "npilosov@rutube.ru";
    };

    programs.delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        side-by-side = true;
        line-numbers = true;
      };
    };
  };
}
