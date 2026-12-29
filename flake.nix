{
 description = "flake";
 inputs = {
	nixpkgs.url = "nixpkgs/nixos-unstable";
	nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
 };
 outputs = inputs@{self, nixpkgs, nixpkgs-unstable, ...}:
 let
	lib = nixpkgs.lib;
	system = "x86_64-linux";
	pkgs = nixpkgs.legacyPackages.${system};
 in {
	nixosConfigurations = {
		nixos = lib.nixosSystem {
			inherit system;
			specialArgs = {
				inherit inputs;
				pkgs-unstable = import nixpkgs-unstable { inherit system; };
			};
			modules = [./configuration.nix];
		};
	};
 };
}
