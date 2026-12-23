{ self, ... }: {
  flake.nixosModules."l-e5470-configuration" = { pkgs, ... }: {
    imports = [
      self.nixosModules."l-e5470-hardware"
      self.nixosModules.host-common
    ];

    environment.systemPackages = with pkgs; [
      godot
      vesktop
      clang
    ];

    networking.hostName = "L-E5470";

    hardware.bluetooth = {
      enable = true;
      settings = {
        General = {
          Experimental = true;
          FastConnectable = true;
        };
      };
    };

    services = {
      upower.enable = true;
      power-profiles-daemon.enable = true;
      esphome.enable = true;
    };

    system.stateVersion = "25.05";
  };
}
