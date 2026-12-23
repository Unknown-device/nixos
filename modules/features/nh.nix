{ ... }: {
  flake.nixosModules.nh = { config, ... }: {
    programs.nh = {
      enable = true;
      clean = {
        enable = true;
        extraArgs = "--keep 5 --keep-since 3d";
      };
      flake = "/home/${config.preferences.user.name}/.config/nixos";
    };
  };
}
