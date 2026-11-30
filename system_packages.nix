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
  jq
  localsend
  direnv
  fzf
  pulseaudio

  # tui
  btop
  #nix-tree
  #yazi
  neovim
  tdf
  ncspot
  myx
  concord-tui

  # archive
  p7zip
  unzip

  # terminal
  alacritty
  foot
  tmux
  grc

  # fish
  fishPlugins.grc
  fishPlugins.pure

  # networking
  wireguard-tools

  # ui
  qutebrowser # no-origin-ublock? 3:
  # cinny-desktop

  # manpages
  tealdeer
  man-pages-posix

  # media
  mpv
  imagemagick
  imv
  aseprite
  #blender
  #blockbench
  ffmpeg
  yt-dlp
  davinci-resolve

  # study
  anki
  obsidian

  # fonts
  nerd-fonts.monofur

  # other stuff
  sqlite
  xwayland-satellite
  goog # goog...
  fuzzel
  cbonsai # tree!!!
]
