{
  pkgs,
  DarkTheme,
  Color,
  ...
}:

{
  imports = [
    ./KScreenLocker.nix
    ./Panels.nix
  ];

  programs.plasma = {
    enable = true;

    workspace = {
      iconTheme = if DarkTheme then "Papirus-Dark" else "Papirus-Light";

      cursor = {
        theme = if DarkTheme then "Bibata-Modern-Ice" else "Bibata-Modern-Classic";
        size = 24;
      };
    };
  };
}
