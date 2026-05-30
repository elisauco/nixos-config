{ config, pkgs, inputs, ... }:
let
  pkgsUnstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system};
in
{
  imports = [
    ../modules/zsh.nix
    ../modules/nvf.nix
    ../modules/noctalia.nix
  ];

  home.username = "elisauco";
  home.homeDirectory = "/home/elisauco";
  home.stateVersion = "25.11";

  home.sessionVariables = {
    GTK_THEME = "adw-gtk3";
    QT_QPA_PLATFORMTHEME = "gtk3";
  };

  gtk = {
    enable = true;

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
      force = true;
    };

    gtk4.theme = null;  # default from 26.05
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
      force = true;
    };

    theme = {
      name = "adw-gtk3";
      package = pkgs.adw-gtk3;
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    cursorTheme = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 24;
    };
  };
  
  services.hyprpolkitagent.enable = true;

  programs = {
    firefox = {
      enable = true;
      configPath = "${config.xdg.configHome}/mozilla/firefox";  # Default from 26.05
    };

    btop = {
      enable = true;
      package = pkgs.btop-rocm;
    };

    git = {
      enable = true;
      settings = {
        user = {
	  name = "Eli Sauco";
          email = "elisey.sauco@gmail.com";
	};
        init.defaultBranch = "main";
	push.autoSetupRemote = true;
	credential.helper = "store";
      };
      signing = {
        format = "ssh";
        key = "~/.ssh/id_ed25519.pub";
	signByDefault = true;
      };
    }; 

    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings."github.com" = {
        hostname = "github.com";
	user = "git";
	identityFile = "~/.ssh/id_ed25519";
	addKeysToAgent = "yes";
      };
    };
  };

  xdg.configFile = {
    "starship.toml".source = ../dotfiles/starship.toml;
  };

  home.packages = with pkgs; [
    yazi
    yaziPlugins.starship
    fastfetch
    unzip

    alacritty
    starship
    networkmanagerapplet
    fd
    openrgb

    pywalfox-native
    tor-browser
    transmission_4-gtk
    thunar
    tumbler
    spotify
  ];
}

