{ self, ... }: {
  flake.nixosModules.host-common = { pkgs, ... }: {
    imports = [
      self.nixosModules.base
      self.nixosModules.caps-esc
      self.nixosModules.nh
      self.nixosModules.nvf
      self.nixosModules.shell
    ];

    boot.loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    networking.networkmanager.enable = true;

    programs = {
      niri = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
      };
      firefox.enable = true;
      zoom-us.enable = true;
    };

    services.displayManager.ly.enable = true;

    environment.systemPackages = [
      self.packages.${pkgs.stdenv.hostPlatform.system}.noctalia
      pkgs.bibata-cursors
      pkgs.nemo
      pkgs.xwayland-satellite
    ];
  };
}
