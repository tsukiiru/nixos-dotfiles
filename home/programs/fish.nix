{ pkgs, ... }: {
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set fish_greeting ""
    '';

    shellAliases = {
      ls = "eza --icons";
      c = "clear";
      nrs = "sudo nixos-rebuild switch --impure --flake ~/nixos-dotfiles#flake-btw";
      live-server = "nix shell nixpkgs#python3 -c python3 -m http.server 8000 --directory";
      mango-wm = "WLR_DRM_DEVICES=/dev/dri/card1 WLR_RENDERER_ALLOW_SOFTWARE=1 mango";
    };

    plugins = [
      {
        name = "grc";
        src = pkgs.fishPlugins.grc.src;
      }
      {
        name = "pure";
        src = pkgs.fishPlugins.pure.src;
      }
    ];
  };
}
