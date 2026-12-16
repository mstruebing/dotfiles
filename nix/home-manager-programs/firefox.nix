{ config, pkgs, ... }:
{

  # Only on darwin
  programs.firefox = pkgs.lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    enable = true;
  };
}
