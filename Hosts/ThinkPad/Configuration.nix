{ pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./Hardware.nix
  ];

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    # variant = "";
    variant = "colemak_dh";
  };

  # Scanner support
  hardware.sane.enable = true;

  # Define a user account.
  users.users."nixos" = {
    isNormalUser = true;
    description = "NixOS";
    extraGroups = [
      "scanner"
      "lp"
    ];
  };

  # Configuración global de Java para usar Java 8 en el sistema
  programs.java = {
    enable = true;
    package = pkgs.jdk8;
  };

  # Si en algún momento necesitas paquetes que no sean libres (no aplica para OpenJDK 8, pero es buena práctica saberlo)
  # nixpkgs.config.allowUnfree = true;

  # System packages
  environment.systemPackages = with pkgs; [
    tree
    wget

    mediawriter
    android-tools

    google-chrome
    brave-origin
    microsoft-edge

    fastfetch

    # Scanner tools
    sane-backends

    # Scanner GUI
    kdePackages.skanpage

    # KDE applications
    kdePackages.kolourpaint
    kdePackages.partitionmanager
  ];

  programs.nix-ld.enable = true;
}
