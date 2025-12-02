{
  config,
  pkgs,
  lib,
  ...
}:

let
  installBootLoader =
    (import (pkgs.path + "/nixos/modules/system/boot/loader/generic-extlinux-compatible") {
      inherit config lib pkgs;
    }).config.content.system.build.installBootLoader;

  populateFirmware =
    (import (pkgs.path + "/nixos/modules/installer/sd-card/sd-image-aarch64.nix") {
      inherit config lib pkgs;
    }).sdImage.populateFirmwareCommands;

  installCmd = pkgs.writeShellScript "populate-boot.sh" ''
    set -e && export PATH=${pkgs.coreutils}/bin:$PATH
    ${builtins.replaceStrings [ "firmware/" ] [ "boot/" ] populateFirmware}
    echo "include usercfg.txt" >> boot/config.txt
    ${installBootLoader} "$@"
  '';
in
{
  system.build.installBootLoader = lib.mkForce installCmd;
}
