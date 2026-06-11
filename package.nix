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

  env = {
    # Workaround build failure on -fno-common toolchains like upstream
    # gcc-10. Otherwise build fails as:
    #   ld: src/zfile.o:/build/source/src/log.h:12: multiple definition of
    #     `print_mtx'; src/ignore.o:/build/source/src/log.h:12: first defined here
    # TODO: remove once next release has https://github.com/ggreer/the_silver_searcher/pull/1377
    NIX_CFLAGS_COMPILE = "-fcommon";
  }
  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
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
