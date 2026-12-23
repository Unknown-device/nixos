{ self, ... }: {
  flake.nixosModules.shell = { pkgs, ... }: {
    imports = [
      self.nixosModules.cli
      self.nixosModules.starship
    ];

    programs.fish.shellAliases = {
      cd = "z";
      ls = "eza --icons=always";
      ll = "eza -l --icons=always";
      la = "eza -a --icons=always";
      lt = "eza --tree --icons=always";
      lla = "eza -la --icons=always";
    };

    environment.systemPackages = [
      self.packages.${pkgs.stdenv.hostPlatform.system}.kitty
    ];
  };
}
