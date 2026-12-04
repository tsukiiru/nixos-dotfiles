{ inputs, ... }: [
  ./programs/zen-browser.nix
  ./programs/nixcord.nix
  ./programs/noctalia.nix
  ./programs/fish.nix
  ./programs/fcitx5.nix
  ./programs/cliphist.nix
  inputs.mangobar.homeManagerModules.default
  ./programs/mangobar.nix
]
