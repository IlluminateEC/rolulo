{
    description = "Rolulo AT Protocol Character System";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    };

    outputs = { self, nixpkgs }:
        let
        	system = "x86_64-linux";
            pkgs = import nixpkgs { inherit system; };
            packages = with pkgs; [
                pnpm
            ];
        in
            {
                devShells.${system}.default = pkgs.mkShell {
                    buildInputs = packages;
                    LD_LIBRARY_PATH = "${pkgs.lib.makeLibraryPath packages}:$LD_LIBRARY_PATH";
                };
            };
}
