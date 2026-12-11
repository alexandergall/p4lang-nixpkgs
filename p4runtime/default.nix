{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  protobuf
}:

stdenv.mkDerivation {
  pname = "p4runtime";
  version = "v1.6.0";
  src = fetchFromGitHub {
    repo = "p4runtime";
    owner = "p4lang";
    ## P4Runtime 1.6.0 with CMake packaging, taken from p4c/cmake/P4Runtime.cmake
    rev = "0bea6a3";
    hash = "sha256-w7LCqEm5yYDjBXxEbtVGo/TND56FPPIOPaSyR/LV2dM=";
  };
  nativeBuildInputs = [ cmake protobuf ];
  cmakeFlags = [
    (lib.cmakeBool "P4RUNTIME_BUILD_CPP" true)
    (lib.cmakeBool "P4RUNTIME_BUILD_GRPC" false)
    (lib.cmakeBool "P4RUNTIME_INSTALL" true)
    (lib.cmakeBool "CMAKE_UNITY_BUILD" false)
  ];
}
