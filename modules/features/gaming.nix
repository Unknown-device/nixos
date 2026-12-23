{ ... }: {
  flake.nixosModules.gaming = { pkgs, ... }: {
    nixpkgs.config.allowUnfree = true;

    programs = {
      steam = {
        enable = true;
        gamescopeSession.enable = true;
      };
      gamemode.enable = true;
    };

    hardware.steam-hardware.enable = true;

    environment = {
      systemPackages = with pkgs; [
        mangohud
        prismlauncher
        protonup-ng
        vulkan-tools
      ];

      sessionVariables.STEAM_EXTRA_COMPAT_TOOLS_PATHS = "\${HOME}/.steam/root/compatibilitytools.d";
    };
  };
}
