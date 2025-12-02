{
  services.openssh = {
    settings.PasswordAuthentication = false;
    enable = true;
  };

  programs.nh = {
    enable = true;
    flake = "/etc/nixos";
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 3";
    };
  };
}
