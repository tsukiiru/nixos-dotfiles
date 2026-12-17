# i'll tidy this up soon i promise!!! TwT

{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    ##### cli #####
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
    zathura

    ##### tui #####
    btop
    #nix-tree
    #yazi
    neovim
    tdf
    #ncspot
    #myx
    concord-tui
    goog
    cbonsai

    ##### music #####
    alsa-utils
    mpd
    mpc
    rmpc
    mpd-mpris

    ###### wm ######
    swaybg
    slurp
    grim
    wl-clipboard
    wayfreeze
    egl-wayland
    rofi
    mako
    libnotify
    bc

    ###### archive ######
    p7zip
    unzip

    ####### terminal #######
    # alacritty
    foot
    tmux
    grc

    ##### fish ######
    fishPlugins.grc
    fishPlugins.pure

    ###### networking ######
    wireguard-tools

    ####### ui #######
    # qutebrowser # vimium works better sadly qwq
    # cinny-desktop
    anki
    obsidian

    ######## manpages ########
    tealdeer
    man-pages-posix

    ######## media ########
    chafa
    mpv
    imagemagick
    imv
    aseprite
    #blender
    #blockbench
    ffmpeg
    yt-dlp
    davinci-resolve
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.monofur
    nerd-fonts.departure-mono

    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
  ];
}
