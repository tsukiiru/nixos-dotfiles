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
  #wget
  jq
  nodejs_22
  localsend
  direnv
  fzf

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
  # qutebrowser
  # no-(actually-good)-adblock? 3:
  # cinny-desktop
  # librewolf
  # librewolf uses more base ram than zen,huhh???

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
