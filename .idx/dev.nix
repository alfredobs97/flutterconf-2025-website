# To learn more about how to use Nix to configure your environment
# see: https://firebase.google.com/docs/studio/customize-workspace
{pkgs}: {
  # Which nixpkgs channel to use.
  channel = "stable-24.11"; # or "unstable"
  # Use https://search.nixos.org/packages to find packages
  packages = [
    pkgs.dart
    pkgs.curl
    pkgs.zulu
  ];
  # Sets environment variables in the workspace
  env = {
    PATH = "$HOME/.pub-cache/bin:$HOME/.local/bin:$PATH";
  };
  # This adds a file watcher to startup the firebase emulators. The emulators will only start if
  # a firebase.json file is written into the user's directory
  services.firebase.emulators = {
    detect = true;
    projectId = "demo-app";
    services = ["auth" "firestore"];
  };
  idx = {
    # Search for the extensions you want on https://open-vsx.org/ and use "publisher.id"
    extensions = [
      "Dart-Code.dart-code"
    ];
    workspace = {
      onCreate = {
        install = ''
          dart pub get
          dart pub global activate jaspr_cli 0.23.5
          mkdir -p "$HOME/.local/bin"
          curl -sSL -o "$HOME/.local/bin/tailwindcss" https://github.com/tailwindlabs/tailwindcss/releases/download/v4.2.4/tailwindcss-linux-x64
          chmod +x "$HOME/.local/bin/tailwindcss"
        '';
        default.openFiles = [
          "lib/app.dart"
        ];
      };
    };
    # Enable previews and customize configuration
    previews = {
      enable = true;
      previews = {
        web = {
          command = ["bash" "-c" "tool/build_css.sh && jaspr serve --port $PORT"];
          manager = "web";
        };
      };
    };
  };
}
