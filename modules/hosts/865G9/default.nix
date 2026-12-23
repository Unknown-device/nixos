{ self, inputs, ... }: {
  flake.nixosConfigurations."865G9" = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules."865g9-configuration"
    ];
  };
}
