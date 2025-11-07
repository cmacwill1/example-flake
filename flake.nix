{
  description = "ME586Lab flake combining latex and python";

  inputs = {
    pythonCore.url = "github:cmacwill1/nixShells?dir=pythonShells/pythonCore";
    pythonBasicPackages.url = "github:cmacwill1/nixShells?dir=pythonShells/pythonBasicPackages";
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self,  nixpkgs, ... }@inputs:
  let
    system = "x86_64-linux";

    pkgs = nixpkgs.legacyPackages.${system};
    python = inputs.pythonCore.packages.${system}.default;
    latex = inputs.latexMain.packages.${system}.default;

    allPythonPackages = inputs.pythonBasicPackages.lib.pythonPackages;
  in
  {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = [
        (python.withPackages (pythonPkgs: allPythonPackages))
        pkgs.hello
        pkgs.cmatrix
      ];
      shellHook = ''
        echo "You now have access to python w/ basic packages, hello, and cmatrix"
      '';
    };
  };
}
