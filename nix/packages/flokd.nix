# The Rust service daemon. See flokd.md.
{ pkgs, lib, version }:

pkgs.rustPlatform.buildRustPackage {
  pname = "flokd";
  inherit version;

  src = lib.cleanSource ../../flokd;
  cargoLock.lockFile = ../../flokd/Cargo.lock;

  nativeBuildInputs = [ pkgs.pkg-config ];
  buildInputs = [ pkgs.aws-lc pkgs.sqlite ];

  meta = {
    description = "Service daemon for flokshell";
    mainProgram = "flokd";
  };
}
