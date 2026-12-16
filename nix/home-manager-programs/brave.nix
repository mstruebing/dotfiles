{ config, pkgs, ... }:
{

  # Only on darwin
  programs.brave = pkgs.lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    enable = true;
    package = pkgs.brave;
    extensions = [
      { id = "dbepggeogbaibhgnhhndojpepiihcmeb"; } # vimium
      { id = "fbpcaneckpeeinnachahnnpapdiaohei"; } # profile-peek
      { id = "mlomiejdfkolichcflejclcbmpeaniij"; } # ghostery
      { id = "nngceckbapebfimnlniiiahkandclblb"; } # bitwarden
      { id = "beakmhbijpdhipnjhnclmhgjlddhidpe"; } # linkding
    ];
  };
}
