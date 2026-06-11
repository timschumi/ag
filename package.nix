{
  lib,
  stdenv,
  autoreconfHook,
  git,
  pkg-config,
  pcre2,
  python3Packages,
  zlib,
  xz,
}:

stdenv.mkDerivation (finalAttrs: {
  name = "silver-searcher";

  src = ./.;

  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
    NIX_LDFLAGS = "-lgcc_s";
  };

  nativeBuildInputs = [
    autoreconfHook
    pkg-config
  ];

  buildInputs = [
    pcre2
    zlib
    xz
  ];

  doCheck = true;
  nativeCheckInputs = [
    python3Packages.cram
    git
  ];
  checkPhase = ''
    runHook preCheck

    make test

    runHook postCheck
  '';

  meta = {
    homepage = "https://github.com/silver-searcher/silver-searcher-ng";
    description = "Code-searching tool similar to ack, but faster";
    maintainers = with lib.maintainers; [ timschumi ];
    mainProgram = "ag";
    platforms = lib.platforms.all;
    license = lib.licenses.asl20;
  };
})
