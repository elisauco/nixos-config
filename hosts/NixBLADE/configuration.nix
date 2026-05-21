{ config, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      inputs.home-manager.nixosModules.default
    ];
  
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  home-manager = {
    useUserPackages = true;
    useGlobalPkgs = true;
    backupFileExtension = "backup";
    users.elisauco = import ../../home/laptop.nix;
  };

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;

    loader = {
      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        default = "saved";
        configurationLimit = 4;
        gfxmodeEfi = "2560x1440";
        gfxmodeBios = "2560x1440";
        splashImage = ../../dotfiles/grub/splash_razer.jpg;
      };
      efi.canTouchEfiVariables = true;
      timeout = 10;
    };
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  hardware = {
    bluetooth.enable = true;

    nvidea.modesetting.enable = true;
    nvidea.open = true;

    graphics.enable = true;
    graphics.enable32Bit = true;
  };

  networking = {
    hostName = "NixBLADE";

    networkmanager.enable = true;
  };

  # Set your time zone.
  time.timeZone = "Europe/London";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_GB.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  services = {
    xserver = {
      xkb = {
        layout = "gb";
        variant = "";
      };

      videoDrivers = [ "nvidea" ];
    };

    getty.autologinUser = "elisauco";
    pipewire.pulse.enable = true;
    blueman.enable = true;
    gvfs.enable = true;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.elisauco = {
    isNormalUser = true;
    description = "elisauco";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  nixpkgs.config.allowUnfree = true;

  users.defaultUserShell = pkgs.zsh;

  programs = {
    
    hyprland = {
      enable = true;
      xwayland.enable = true;
    };

    zsh.enable = true;
    

    zsh.loginShellInit = ''
      if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
        exec hyprland
      fi
    '';
  };

  environment.systemPackages = with pkgs; [
    nano
    wget
    git
    rsync
    tmux
    gcc
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}
