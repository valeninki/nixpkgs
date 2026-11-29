{
  pkgs,
  lib,
}:

pkgs.rustPlatform.buildRustPackage rec {
  pname = "psa-update";
  version = "1.0.14";

  src = pkgs.fetchFromGitHub {
    owner = "zeld";
    repo = pname;
    rev = version;
    hash = "sha256-wE1xL/XyyZ3ezeIwFf4zIPMXxI7ngZ+tCOJ8AjIG33A=";
  };

  cargoHash = "sha256-Tu10BiKCILvF9t8HjY0cFO5ISs8EEB0DBV+Z7Pkdm9A=";

  nativeBuildInputs = [ pkgs.pkg-config ];

  buildInputs = [ pkgs.openssl ];

  meta = with lib; {
    description = "CLI alternative to Stellantis (Peugeot/Citroën/DS/Opel) update applications for car infotainment systems";
    homepage = "https://github.com/zeld/psa-update";
    license = licenses.unlicense;
    platforms = platforms.linux;
    mainProgram = "psa-update";
    maintainers = [ { name = "Kerem"; } ];
  };
}
