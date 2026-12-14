
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ninja,
  pkg-config,
  python3,
  qt6,
  # wrapQtAppsHook,
  opencv,
  gst_all_1,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "obsbot-linux";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "NYANLAUNCHER";
    repo = "obsbot-linux";
    rev = "main"; # Replace with a pinned commit SHA
    hash = "sha256-huQD/zYn8HWH/iEzZlf+tpOmwr8+O+T7qWhP5D/YlPg=";
  };

  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
    python3
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    qt6.qtbase
    qt6.qtdeclarative
    qt6.qtwayland

    opencv

    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
  ];

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Release"
    "-DENABLE_PREVIEW=ON"
    "-DENABLE_EFFECTS=ON"
    "-DENABLE_CUDA_EFFECTS=OFF"
  ];

  meta = {
    description = "Native Linux manager for OBSBOT webcams";
    homepage = "https://github.com/NYANLAUNCHER/obsbot-linux";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "obsbot-manager";
  };
})
