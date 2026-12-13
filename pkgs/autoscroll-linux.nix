{ lib, stdenv, fetchFromGitHub, cmake }:
  stdenv.mkDerivation {
    pname = "autoscroll";
    version = "1.0.0";

    src = fetchFromGitHub {
      owner = "NYANLAUNCHER";
      repo = "autoscroll-linux";
      rev = "main";
      hash = "sha256-HcTQFMbjrvnYyJw4tQsS/tt/tFN1lVycrkU0QFb+r/Y=";
    };

    nativeBuildInputs = [ cmake ];

    cmakeFlags = [
      "-DBUILD_TESTS=OFF"
      "-DBUILD_DOCS=OFF"
    ];

    meta = {
      description = "System-wide mouse autoscroll for Linux";
      homepage = "https://github.com/NYANLAUNCHER/autoscroll-linux";
      license = lib.licenses.mit;
      platforms = lib.platforms.linux;
      mainProgram = "autoscroll";
    };
  }
