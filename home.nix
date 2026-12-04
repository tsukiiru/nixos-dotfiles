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
    username = "tsuki";
    homeDirectory = "/home/tsuki";
    stateVersion = "25.05";
  }
  // import ./config/sourcing.nix { };

  gtk = {
    colorScheme = "dark";
    cursorTheme = "BreezeX-RosePineDawn-Linux";
  };
}
