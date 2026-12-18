{
 description = "flake";
 inputs = {
	nixpkgs.url = "nixpkgs/nixos-26.11";
 };
 outputs = {self, nixpkgs,  ...}:
 let
	lib = nixpkgs.lib;
	system = "x86_64-linux";
	pkgs = nixpkgs.legacyPackages.${system};
 in {
	nixosConfigurations = {
		nixos = lib.nixosSystem {
			inherit system;
			modules = [./configuration.nix];
		};
	};
 };
}
