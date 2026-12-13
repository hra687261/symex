{ pkgs ? import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/master.tar.gz";
  }) {}
}:

let
  smtml = pkgs.ocamlPackages.smtml.overrideAttrs (old: {
    version = "0.32.0-unstable-ae9fbcd";
    src = pkgs.fetchFromGitHub {
      owner = "formalsec";
      repo = "smtml";
      rev = "ae9fbcd658295ef00841db1a48ca9141b561a4ed";
      hash = "sha256-pPTqD8B1xtHYXdDg8ZnjcRgQgaZLkNxRnHYIRNtSTtU=";
    };
    doCheck = false;
  });
in

pkgs.mkShell {
  name = "symex-dev-shell";
  dontDetectOcamlConflicts = true;
  nativeBuildInputs = with pkgs.ocamlPackages; [
    dune_3
    findlib
    alcotest
    bisect_ppx
    #landmarks
    #landmarks-ppx
    #mdx
    merlin
    ocaml
    ocamlformat
    ocp-browser
    ocp-index
    ocb
    odoc
    alcotest
  ];
  buildInputs = with pkgs.ocamlPackages; [
    fmt
    prelude
    smtml
  ];
}
