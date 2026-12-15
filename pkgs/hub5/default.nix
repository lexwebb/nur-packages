{
  lib,
  fetchurl,
  stdenvNoCC,
}:
let
  version = "0.1.1";
  sources = {
    x86_64-linux = fetchurl {
      url = "https://github.com/lexwebb/virgin-hub-5-management-api/releases/download/v${version}/hub5_${version}_linux_amd64.tar.gz";
      hash = "sha256-aAjArrhDNlg+pP7HFgvoSakDtJDwpHrvpq6UFdWoJRs=";
    };
    aarch64-linux = fetchurl {
      url = "https://github.com/lexwebb/virgin-hub-5-management-api/releases/download/v${version}/hub5_${version}_linux_arm64.tar.gz";
      hash = "sha256-+WjlWoCZACJ8QRWAHNgWZv7Qc26urPREasa0n5r2zEM=";
    };
  };
in
stdenvNoCC.mkDerivation {
  pname = "hub5";
  inherit version;
  src = sources.${stdenvNoCC.hostPlatform.system};
  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    install -Dm755 ./hub5 "$out/bin/hub5"
    runHook postInstall
  '';

  meta = {
    description = "Unofficial CLI for the local Virgin Media Hub 5 management API";
    homepage = "https://github.com/lexwebb/virgin-hub-5-management-api";
    license = lib.licenses.mit;
    mainProgram = "hub5";
    platforms = [ "x86_64-linux" "aarch64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
