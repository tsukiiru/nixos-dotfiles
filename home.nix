{ lib, inputs, ... }:
{
  imports = import ./home/imports.nix { inherit inputs; } ++ [ ./home/portals.nix ];

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "discord"
      "discord-unwrapped"
      "spotify"
    ];

  home = {
    username = "aru";
    homeDirectory = "/home/aru";
    stateVersion = "25.05";
  }
  // import ./config/sourcing.nix { };

  gtk = {
    colorScheme = "dark";
    cursorTheme = "BreezeX-RosePineDawn-Linux";
  };
}
