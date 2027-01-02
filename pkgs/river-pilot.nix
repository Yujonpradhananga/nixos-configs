{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, wrapGAppsHook3,
  webkitgtk_4_1, gtk3, glib-networking, libsoup_3, openssl,
  libayatana-appindicator }:

stdenv.mkDerivation rec {
  pname = "river-pilot";
  version = "270101-7b2bb881";

  src = fetchurl {
    url = "https://github.com/riverai-org/river-pilot/releases/download/river-pilot%2F${version}/River-Pilot-linux-x86_64.deb";
    hash = "sha256-d0uQ6LSPYAZ55wJtK2j4702Z5NfGhIUGgLDjO5qOZ8k=";
  };

  nativeBuildInputs = [ dpkg autoPatchelfHook wrapGAppsHook3 ];
  buildInputs = [
    webkitgtk_4_1 gtk3 glib-networking libsoup_3 openssl
    stdenv.cc.cc.lib
  ];
  runtimeDependencies = [ libayatana-appindicator ];

  unpackPhase = "dpkg-deb -x $src .";
  installPhase = ''
    mkdir -p $out
    cp -r usr/* $out/

    grep -rIl '/usr/lib/river-pilot' $out | while read -r f; do
      substituteInPlace "$f" \
        --replace-fail /usr/lib/river-pilot $out/lib/river-pilot
    done
  '';
}
