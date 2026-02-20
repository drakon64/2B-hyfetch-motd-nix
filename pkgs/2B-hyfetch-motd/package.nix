{
  pkgs,
  stdenvNoCC,
  lib,
  fetchFromGitHub,
  nix-update-script,
}:
stdenvNoCC.mkDerivation {
  pname = "2B-hyfetch-motd";
  version = "0-unstable-2026-01-15";

  src = fetchFromGitHub {
    owner = "SakuSnack";
    repo = "2B-hyfetch-motd";
    rev = "9d863d999c108a8d5b651a3046b012e913755b4c";
    hash = "sha256-rT2OFqh+izbaKFmtRRj2YwoSliVtu555juZs3YRZCXo=";
  };

  installPhase =
    let
      dataLocation = ''
        dataLocation=""
        if [ -z $XDG_DATA_HOME ]; then
        	dataLocation="$HOME/.local/share/thats-so-random"
        else
        	dataLocation="$XDG_DATA_HOME/thats-so-random"
        fi
        logoLocation="$dataLocation/logos"'';
    in
    ''
      runHook preInstall

      substituteInPlace thats-so-random.sh --replace-fail '${dataLocation}' logoLocation="$out/logos"

      mkdir -p $out/bin

      cp thats-so-random.sh $out/bin/thats-so-random.sh
      chmod 0555 $out/bin/thats-so-random.sh
      cp -r $src/thats-so-random-logos/ $out/logos/

      runHook postInstall
    '';

  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

  meta = {
    mainProgram = "thats-so-random.sh";
    description = "Get greeted by a proud 2B when you open your terminal";
    homepage = "https://github.com/SakuSnack/2B-hyfetch-motd";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ drakon64 ];
  };
}
