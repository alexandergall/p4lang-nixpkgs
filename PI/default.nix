{ stdenv
, fetchFromGitHub
, autoreconfHook
, readline
, pkg-config
, python3
, protobuf
, grpc
, boost
}:

stdenv.mkDerivation (finalArgs: {
  pname = "PI";
  version = "v0.1.7";
  src = fetchFromGitHub {
    repo = "PI";
    owner = "p4lang";
    rev = "${finalArgs.version}";
    hash = "sha256-63UWcLBlfs39nl/sdB582HiimuObT+EumoQxLqIutwI=";
    fetchSubmodules = true;
  };
  nativeBuildInputs = [ autoreconfHook pkg-config python3 ];
  buildInputs = [ readline protobuf grpc boost ];
  enableParallelBuilding = true;
  configureFlags = [
    "--with-proto"
    "--with-cli"
    ## The detection code in proto/m4/ax_boost_system.m4 doesn't work properly
    "--with-boost-libdir=${boost}/lib"
  ];
})
