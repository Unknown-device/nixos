{ self, inputs, ... }:

{
  flake.nixosConfigurations.L-E5470 = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules."l-e5470-configuration"
    ];
  };
}
