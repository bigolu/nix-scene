{ packages, config, system, defaultConfig ? ./default-config.nix, }:
let
  mergedConfig = (import defaultConfig) // (import config);
in
mergedConfig.buildEnv {
  nixpkgs = mergedConfig.nixpkgs { inherit system; };
  inherit packages;
}
