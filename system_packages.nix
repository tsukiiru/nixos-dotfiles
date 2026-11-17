# i'll tidy this up i promise!!! TwT

{
  pkgs,
  ...
}:
with pkgs;
[
  # cli
  git
  bat
  eza
  tree
  ripgrep
  fd
  fastfetch
  fontconfig
  wget
  jq
  nodejs_22
  localsend
  direnv

  # tui
  btop
  nix-tree
  yazi
  neovim

  # archive
  p7zip
  unzip

  # terminal
  alacritty
  tmux

  # networking
  wireguard-tools

  # wine
  #wineWow64Packages.stable
  #winetricks
  #libstrangle

  # manpages
  tealdeer
  man-pages-posix

  # media
  imagemagick
  imv
  aseprite
  #blender
  #blockbench
  ffmpeg
  yt-dlp
  vlc
  zathura
  davinci-resolve

  # study
  anki
  obsidian

  # fonts
  nerd-fonts.monofur

  # fun stuff
  sqlite
  xwayland-satellite
  goog # goog...
  fuzzel
  cbonsai # tree!!!
  evtest
  cinny-desktop
]
