{ config, pkgs, inputs, ... }:
let
  pkgsUnstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system};
in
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
  
  services.hyprpolkitagent.enable = true;
  wayland.windowManager.hyprland.systemd.enable = true;

  programs = {
    noctalia-shell.enable = true;

    firefox.enable = true;
    btop.enable = true;

    neovim = {
      enable = true;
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
      matchBlocks."github.com" = {
        hostname = "github.com";
	user = "git";
	identityFile = "~/.ssh/id_ed25519";
	addKeysToAgent = "yes";
      };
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

  xdg.desktopEntries.steam = {
    name = "Steam";
    prefersNonDefaultGPU = false;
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

    pywalfox-native
    tor-browser
    transmission_4-gtk
    xfce.thunar
    spotify
  ];
}

