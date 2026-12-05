{
    description = "my nixos system flake";
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
        wrappers = {
            url = "github:BirdeeHub/nix-wrapper-modules";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };
    outputs = { self, ... }@inputs: {
        nixosConfigurations = {
            "ideapad-15IML05" = inputs.nixpkgs.lib.nixosSystem {
                specialArgs = {
                    inherit inputs;
                };
                modules = [
                    ./modules/conf.nix
                    ./hosts/15IML05.nix
                ];
            };

            nixos = self.nixosConfigurations."ideapad-15IML05";
        };
        packages = builtins.mapAttrs (system: pkgs: {
            luattyss = pkgs.callPackage ./packages/luattyss/package.nix {};
        }) inputs.nixpkgs.legacyPackages;
    };
}
