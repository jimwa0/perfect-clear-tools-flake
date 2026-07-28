{
  lib,
  stdenv,
  fetchzip,
  makeWrapper,
  jre,
}:
stdenv.mkDerivation rec {
  name = "solution-finder";
  version = "1.43"; # ignore prefix "v"

  src = fetchzip {
    url = "https://github.com/knewjade/solution-finder/releases/download/v${version}/solution-finder-${version}.zip";
    hash = "sha256-pZtsma/hYokJHhgBgq7C0ctht5rVh8sL/CyrzRElc9k=";
    stripRoot = false;
  };

  nativeBuildInputs = [
    makeWrapper
  ];

  installPhase = ''
    install -Dm644 $src/sfinder.jar \
      $out/share/sfinder/sfinder.jar

    makeWrapper ${jre}/bin/java $out/bin/sfinder \
      --add-flags "-jar $out/share/sfinder/sfinder.jar"
  '';

  meta = {
    homepage = "https://github.com/knewjade/solution-finder";
    description = "Tetris: Find perfect clears, combos, T-spins";
    platforms = lib.platforms.linux;
    mainProgram = "sfinder";
  };
}
