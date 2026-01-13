{

  inputs = {
    miso.url = "github:dmjio/miso";
    threehs.url = "github:three-hs/three.hs";
  };

  outputs = { self, nixpkgs, ... } @ inputs:
    inputs.miso.inputs.flake-utils.lib.eachDefaultSystem (system:
      with (builtins.fromJSON (builtins.readFile ./flake.lock));
      let pkgs = import (nixpkgs) { inherit system; };
      in {
        devShells.default = inputs.miso.outputs.devShells.${system}.default;
        packages.default = pkgs.writeScriptBin "haddock" ''
          #!/usr/bin/env bash
          export PATH=$PATH:${pkgs.git}/bin:${pkgs.cabal-install}/bin
          git clone --depth=1 https://github.com/three-hs/three.hs
          cd three.hs
          cabal update
          cabal haddock-project --hoogle
        '';
      });
}


