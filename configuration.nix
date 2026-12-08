{
  pkgs,
  lib,
  ...
}:
let
  # define some packages :3
  sys_pkgs = import ./system_packages.nix pkgs;
  fonts_pkgs = with pkgs; [
    nerd-fonts.monofur

    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
  ];

  milk = pkgs.fetchFromGitHub {
    owner = "tsukiiru";
    repo = "MilkGrub";
    rev = "28644023f74e4830d97ef3a551714fe6c984f02b";
    sha256 = "0a3ap455sl0npch5jh51gqc18fj7d97r5xqrqlj29v56sm4k8cvj";
  };
in
{
  imports = [
    /etc/nixos/hardware-configuration.nix
  ];

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "aseprite"
      "nvidia-x11"
      "nvidia-settings"
      "nvidia-kernel-modules"
      "davinci-resolve"
      "obsidian"
    ];
  nixpkgs.config.nvidia.acceptLicense = true;

  boot = {
    kernelParams = [
      "nvidia-drm.fbdev=1"
    ];
    loader = {
      efi.canTouchEfiVariables = true;
      grub = {
        enable = true;
        efiSupport = true;
        devices = [ "nodev" ];
        useOSProber = true;
        theme = milk;
      };
    };
  };

  networking = {
    hostName = "izumi";
    nameservers = [
      "1.1.1.1"
      "9.9.9.9"
    ]; # set dns to cloudflare & quad9
    networkmanager.enable = true;
  };

  time.timeZone = "Asia/Ho_Chi_Minh";

  security.polkit.enable = true;

  services = {
    gnome.gnome-keyring.enable = true;
    pipewire = {
      enable = true;
      pulse.enable = true;
    };
    flatpak.enable = true;
    getty.autologinUser = "tsuki";
    xserver.videoDrivers = [ "nvidia" ];
  };

  fonts.packages = fonts_pkgs;

  environment = {
    systemPackages = sys_pkgs;
    variables = {
      EDITOR = "nvim";
    };
    sessionVariables = rec {
      XDG_BIN_HOME = "$HOME/.local/bin";
      # local binary path, yay! :3
      PATH = [
        "${XDG_BIN_HOME}"
      ];
    };
  };

  programs = {
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        curl
      ];
    };

    mango.enable = true;
    niri.enable = false;

    bash.interactiveShellInit = ''
      if [[ $(${pkgs.procps}/bin/ps --no-header --pid=$PPID --format=comm) != "fish" && -z ''${BASH_EXECUTION_STRING} ]]
        then
          shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=""
          exec ${pkgs.fish}/bin/fish $LOGIN_OPTION
      fi
    '';
    fish.enable = true;
    steam = {
      enable = false;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };
  };

  i18n.inputMethod = {
    type = "fcitx5";
    enable = true;
    fcitx5.addons = with pkgs; [
      qt6Packages.fcitx5-configtool
      qt6Packages.fcitx5-unikey
      fcitx5-bamboo
      fcitx5-mozc
      fcitx5-tokyonight
    ];
  };

  xdg.portal.enable = true;

  users = {
    users.tsuki = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "video"
        "render"
        "input"
      ];
    };
  };

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };

    nvidia = {
      modesetting.enable = true;
      open = false;
      branch = "legacy_535"; # old branch since i'm BROKE
      powerManagement.enable = false;
      nvidiaSettings = false;
    };

  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "26.05";
}
