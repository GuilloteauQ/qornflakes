{ stdenv, fetchFromGitHub }:

stdenv.mkDerivation rec {
    pname = "cooja-ng";
    version = "0.5.0";
    src = fetchFromGitHub {
        owner = "mikroverk";
        repo = pname;
        rev = "v${version}";
        sha256 = "sha256-QkcaIbnJUkS/FGtVAs2SNVjw2rY22WtnjVHm6d0Wzxc=";
    };
    installPhase = ''
        make install PREFIX=$out
    '';
}
