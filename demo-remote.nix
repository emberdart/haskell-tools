{ nixpkgs ? <nixpkgs> {},
  haskell-tools ? import (builtins.fetchTarball "https://github.com/emberdart/haskell-tools/archive/haskell-updates.tar.gz") {
    inherit nixpkgs;
    inherit compiler;
  },
  compiler ? "ghc912"
}:
let
  tools = haskell-tools compiler;
  shell = tools.haskellPackages.shellFor {
    packages = p: [];
    buildTools = tools.defaultBuildTools;
  };
in
{
  inherit shell;
}
