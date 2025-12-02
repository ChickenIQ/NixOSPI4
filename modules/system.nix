{ inputs, ... }:
{
  imports = with inputs; [
    nixos-hardware.nixosModules.raspberry-pi-4
    impermanence.nixosModules.impermanence
    disko.nixosModules.disko
  ];

  nix = {
    channel.enable = false;
    settings.experimental-features = "nix-command flakes";
  };

  nixpkgs = {
    config.allowUnfree = true;
    hostPlatform.system = "aarch64-linux";
  };

  system.stateVersion = "25.11";
}
