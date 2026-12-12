{ pkgs, ... }:
let
  sdk26 = pkgs.apple-sdk_26;

  qt26 = pkgs.qt6.overrideScope (qfinal: qprev: {
    qtbase = qprev.qtbase.overrideAttrs (o: {
      buildInputs = (o.buildInputs or []) ++ [ sdk26 ];
    });
    qt3d = qprev.qt3d.overrideAttrs (o: {
      buildInputs = (o.buildInputs or []) ++ [ sdk26 ];
    });
    qtspeech = qprev.qtspeech.overrideAttrs (o: {
      buildInputs = (o.buildInputs or []) ++ [ sdk26 ];
    });
  });

  mupdf287 = pkgs.mupdf.overrideAttrs (old: {
    version = "1.28.7";
    src = pkgs.fetchurl {
      url = "https://github.com/ArtifexSoftware/mupdf-downloads/releases/download/1.28.7/mupdf-1.28.7-source.tar.gz";
      hash = "sha256-QFJSfFBk3BUDP4wthCZlr9QJvlIMn1KUXvcD5d7J0+o=";
    };
  });

  sioyek-26 = (pkgs.sioyek.override { qt6 = qt26; mupdf = mupdf287; }).overrideAttrs (old: {
    version = "2.0.0-unstable-2026-12-10";
    src = pkgs.fetchFromGitHub {
      owner = "ahrm";
      repo = "sioyek";
      rev = "9b0ebb23b14ff46bd2d50a280eec27c4b67afe88";
      hash = "sha256-U7oLZ+a/P+G36gDm1XK1gK6auzMC8hlZgjJPOR5WoHU=";
    };
    buildInputs = old.buildInputs ++ [ sdk26 ];
    dontWrapQtApps = true;
    postInstall = (old.postInstall or "") + ''
      mkdir -p $out/Applications/sioyek.app/Contents/Resources
      ln -sfn ../MacOS/shaders $out/Applications/sioyek.app/Contents/Resources/shaders
      ln -sfn ../MacOS/prefs.config $out/Applications/sioyek.app/Contents/Resources/prefs.config
      ln -sfn ../MacOS/keys.config $out/Applications/sioyek.app/Contents/Resources/keys.config
      ln -sfn ../MacOS/tutorial.pdf $out/Applications/sioyek.app/Contents/Resources/tutorial.pdf

      cp ${../assets/sioyek.icns} $out/Applications/sioyek.app/Contents/Resources/sioyek.icns
      /usr/bin/plutil -replace CFBundleIconFile -string "sioyek" $out/Applications/sioyek.app/Contents/Info.plist || true

      /usr/bin/codesign --force --deep --sign - --identifier org.sioyek.sioyek $out/Applications/sioyek.app || true
    '';
  });
in {
  home-manager.users.kylehuang = {
    programs.sioyek = {
      enable = true;
      package = sioyek-26;
      config = {
        startup_commands = [ "toggle_dark_mode" ];
      };
      bindings = {
        "set_mark" = "<unbound>";
        "fit_to_page_width" = "m";
      };
    };
  };
  environment.systemPackages = [ sioyek-26 ];
}
