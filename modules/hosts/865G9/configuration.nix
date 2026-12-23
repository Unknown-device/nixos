{ self, ... }: {
  flake.nixosModules."865g9-configuration" =
    {
      config,
      pkgs,
      ...
    }:
    {
      imports = [
        self.nixosModules."865g9-hardware"
        self.nixosModules.host-common
        self.nixosModules.gaming
      ];

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      networking.hostName = "865G9";

      programs.localsend.enable = true;

      security.rtkit.enable = true;

      services = {
        printing.enable = true;
        pipewire = {
          enable = true;
          alsa.enable = true;
          alsa.support32Bit = true;
          pulse.enable = true;
        };
      };

      users.users.${config.preferences.user.name}.packages = with pkgs; [
        vim
        easyeda2kicad
        kicad
        legcord
      ];

      system.stateVersion = "26.05";
    };
}
