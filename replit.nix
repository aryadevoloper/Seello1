{ pkgs }: {
  deps = [
    pkgs.nodejs_20
    pkgs.git
    pkgs.curl
    pkgs.unzip
    pkgs.xz
    pkgs.zip
    pkgs.gnumake
    pkgs.gcc
    pkgs.pkg-config
    pkgs.glib
    pkgs.glibc
    pkgs.libGL
  ];
}
