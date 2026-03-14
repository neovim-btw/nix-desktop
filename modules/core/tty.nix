{ pkgs, ... }:

{
  services.kmscon = {
    enable = false;
    hwRender = false;
  };
}
