{
  self,
  inputs,
  ...
}: {
  flake.nixosModules."865G9Configuration" = {
    config,
    pkgs,
    ...
  }: {
    imports = [
      self.nixosModules."865G9Hardware"
      self.nixosModules.caps-esc
      self.nixosModules.nh
      self.nixosModules.nvf
      self.nixosModules.base
      self.nixosModules.shell
      self.nixosModules.cli
    ];

    programs.zoom-us.enable = true;
      programs.localsend.enable = true;
    programs.niri.enable = true;
    programs.niri.package = self.packages."${pkgs.system}".niri;
    services.displayManager.ly.enable = true;

    # Use the systemd-boot EFI boot loader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    hardware.graphics = {
      enable = true;
      enable32Bit = true; # Optional: needed for 32-bit apps like Wine/Steam
    };

    networking.hostName = "nixos"; # Define your hostname.

    networking.networkmanager.enable = true;

    time.timeZone = "Europe/Berlin";

    i18n.defaultLocale = "en_US.UTF-8";

    i18n.extraLocaleSettings = {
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

    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

    # Enable CUPS to print documents.
    services.printing.enable = true;

    # Enable sound with pipewire.
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      # If you want to use JACK applications, uncomment this
      # jack.enable = true;
    };

    users.users."hadi-io" = {
      isNormalUser = true;
      description = "Hadi";
      extraGroups = ["dialout" "networkmanager" "wheel"];
      packages = with pkgs; [
        git
        vim
        prismlauncher
        easyeda2kicad
        kicad
        legcord
        xwayland-satellite
      ];
    };

    programs.firefox.enable = true;

    nixpkgs.config.allowUnfree = true;
    nixpkgs.config.allowUnsafe = true;
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    system.stateVersion = "26.05"; # Did you read the comment?
  };
}
