{
  description = "Custom Niri quickshell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;

      runtimeTools = pkgs: [
        pkgs.niri
        pkgs.brightnessctl
        pkgs.iproute2
        pkgs.getent
        pkgs.inetutils
        pkgs.xdg-utils
        pkgs.ghostty
        pkgs.libnotify
      ];

      mkQuickshell =
        pkgs:
        pkgs.symlinkJoin {
          name = "quickshell-wrapped";
          paths = [ pkgs.quickshell ];
          nativeBuildInputs = [ pkgs.makeWrapper ];
          meta = (pkgs.quickshell.meta or { }) // {
            mainProgram = "quickshell";
          };
          postBuild = ''
            wrapProgram $out/bin/quickshell \
              --set QT_NO_XDG_DESKTOP_PORTAL 1 \
              --prefix PATH : ${pkgs.lib.makeBinPath (runtimeTools pkgs)}
          '';
        };
    in
    {
      # ---- Home Manager module ----
      homeManagerModules.default =
        {
          config,
          lib,
          pkgs,
          ...
        }:
        {
          options.programs.sakana-shell.enable = lib.mkEnableOption "Quickshell niri bar";

          config = lib.mkIf config.programs.sakana-shell.enable {
            programs.quickshell = {
              enable = true;
              package = mkQuickshell pkgs;
              configs.sakana-shell = self;
              activeConfig = "sakana-shell";
              systemd.enable = true;
            };

            fonts.fontconfig.enable = true;
            home.packages = [ pkgs.nerd-fonts._0xproto ];
          };
        };

      # ---- Development shell ----
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          qtDeps = with pkgs.kdePackages; [
            qtdeclarative
            qtsvg
            qt5compat
            qtmultimedia
            qtwayland
          ];
        in
        {
          default = pkgs.mkShell {
            packages = [ (mkQuickshell pkgs) ] ++ qtDeps;
            shellHook = ''
              export QML2_IMPORT_PATH="${pkgs.quickshell}/lib/qt-6/qml:${pkgs.lib.makeSearchPath "lib/qt-6/qml" qtDeps}''${QML2_IMPORT_PATH:+:$QML2_IMPORT_PATH}"
            '';
          };
        }
      );
    };
}
