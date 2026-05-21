{ config, pkgs, inputs, ... }:
{
  imports = [
    inputs.noctalia.homeModules.default
  ];
  
  home.username = "elisauco";
  home.homeDirectory = "/home/elisauco";
  home.stateVersion = "25.11";

  home.sessionVariables = {
    GTK_THEME = "Materia-dark";
    QT_QPA_PLATFORMTHEME = "gtk3";
  };

  gtk = {
    enable = true;

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    theme = {
      name = "Materia-dark";
      package = pkgs.materia-theme;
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
  
  programs = {
    noctalia-shell = {
      enable = true;
    };

    firefox.enable = true;
    btop.enable = true;

    neovim = {
      enable = true;
    };

    git = {
      enable = true;
      signing = {
        key = "ssh-ed25519 AAAAC3NzaC1lZDI1nTE5AAAAIHY07c4Zqsc2NlnNXDKp6Ls9Bibr9tRhRuP6DD9kwEYX elisey.sauco@gmail.com";

	signByDefault = true;
      };
      settings = {
        gpg = {
          format = "ssh";
	};
      };
    }; 
    ssh = {
      enable = true;
      addKeysToAgent = "yes";
    };


    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;

      history = {
        size = 10000;
        ignoreAllDups = true;
	path = "$HOME/.zsh_history";
	ignorePatterns = ["rm *" "pkill *" "cp *"];
      };

      shellAliases = {
        sudo = "sudo ";
	vi = "nvim";
	vim = "nvim";
	c = "clear";
	ll = "ls -la";
	".." = "cd ../";
	"..." = "cd .../";
	nixswitch = "sudo nixos-rebuild switch";
	nixgc = "sudo nix-collect-garbage";
      };

      initContent = ''
        eval "$(starship init zsh)"
	(cat ~/.cache/wal/sequences &)
	source ~/.cache/wal/colors-tty.sh
      '';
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
    pywal
    networkmanagerapplet
    swww
    fd
    hypridle

    pywalfox-native
    xfce.thunar
    spotify
  ];

}

