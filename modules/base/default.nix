{ ... }:

{
  flake.nixosModules.base =
    {
      config,
      lib,
      ...
    }:
    {
      options.preferences.user = {
        name = lib.mkOption {
          type = lib.types.str;
          default = "hadi-io";
          description = "Username for the primary user.";
        };

        description = lib.mkOption {
          type = lib.types.str;
          default = "Hadi";
          description = "Full name for the primary user.";
        };
      };

      config = {
        nix.settings.experimental-features = [
          "nix-command"
          "flakes"
        ];

        nixpkgs.config.allowUnfree = true;

        time.timeZone = "Europe/Berlin";

        i18n = {
          defaultLocale = "en_US.UTF-8";

          extraLocaleSettings = {
            LC_ADDRESS = "de_DE.UTF-8";
            LC_IDENTIFICATION = "de_DE.UTF-8";
            LC_MEASUREMENT = "de_DE.UTF-8";
            LC_MONETARY = "de_DE.UTF-8";
            LC_NAME = "de_DE.UTF-8";
            LC_NUMERIC = "de_DE.UTF-8";
            LC_PAPER = "de_DE.UTF-8";
            LC_TELEPHONE = "de_DE.UTF-8";
            LC_TIME = "de_DE.UTF-8";
          };
        };

        services.xserver.xkb = {
          layout = "us";
          variant = "";
        };

        users.users.${config.preferences.user.name} = {
          isNormalUser = true;
          description = config.preferences.user.description;
          extraGroups = [
            "dialout"
            "networkmanager"
            "wheel"
          ];
        };
      };
    };
}
