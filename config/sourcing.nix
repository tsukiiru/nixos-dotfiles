{ ... }: {
  file = {
    ".config/nvim".source = ./nvim;
    ".config/niri".source = ./niri;
    ".config/wezterm".source = ./wezterm;
    ".config/Wallpapers".source = ./Wallpapers;
    ".config/fastfetch".source = ./fastfetch;
    ".config/alacritty".source = ./alacritty;
    ".config/noctalia".source = ./noctalia;
    ".config/foot".source = ./foot;
    ".local/bin/recorder.sh".source = ./scripts/recorder.sh;
    ".tmux.conf".source = ./.tmux.conf;
    ".face".source = ./.face;
  };
}
