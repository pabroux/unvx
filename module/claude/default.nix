{
  config,
  pkgs,
  unvx,
  ...
}: let
  linkFile = files:
    builtins.listToAttrs (map (file: {
        name = "claude/${file}";
        value = {
          source = config.lib.file.mkOutOfStoreSymlink "${unvx.directory.module}/claude/${file}";
          target = ".config/claude/${file}";
        };
      })
      files);
in {
  home.packages = [
    pkgs.claude-code
    pkgs.rtk
  ];

  nixpkgs.config.allowUnfreePackages = [
    "claude-code"
  ];

  home.file = linkFile [
    "settings.json"
  ];
}
