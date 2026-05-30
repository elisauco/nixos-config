{ config, pkgs, ... }:
{
  programs.zsh = {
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
      "..." = "cd ../../";
      nixswitch = "sudo nixos-rebuild switch --flake /etc/nixos";
      nixgc = "sudo nix-collect-garbage";
    };

    profileExtra = ''
      if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
        exec uwsm start hyprland-uwsm.desktop
      fi
    '';

    initContent = ''
      eval "$(starship init zsh)"
    '';
  };
}

