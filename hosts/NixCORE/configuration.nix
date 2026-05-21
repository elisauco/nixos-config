{ config, pkgs, inputs, ... }:
let
  pkgsUnstable = inputs.nixpkgs-unstable.legacyPackages.x86_64-linux;
in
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
    users.elisauco = import ../../home/workstation.nix;
  };

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    initrd.kernelModules = [ "amdgpu" ];

    loader = {
      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        default = "saved";
        configurationLimit = 4;
        gfxmodeEfi = "2560x1440";
        gfxmodeBios = "2560x1440";
        splashImage = ../../dotfiles/grub/splash.jpg;

        extraEntries = ''
          menuentry "Windows 11" {
	    savedefault
            insmod part_gpt
            insmod fat
            search --file --no-floppy --set=root /EFI/Microsoft/Boot/bootmgfw.efi
            chainloader /EFI/Microsoft/Boot/Bootmgfw.efi
          }
        '';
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

  systemd.services.toggle-xhc = {
    description = "Toggle XHC wake sources";
    serviceConfig.Type = "oneshot";
    script = ''
      for dev in XHC1 XHC2; do
        echo $dev > /proc/acpi/wakeup
      done
    '';
    wantedBy = [ "multi-user.target" ];
  };

  hardware = {
    bluetooth.enable = true;

    graphics.enable = true;
    graphics.enable32Bit = true;
  };

  networking = {
    hostName = "NixCORE";
    networkmanager.enable = true;

    firewall = {
      allowedTCPPorts = [ 8080 ];
    };
  };

  virtualisation = {
    libvirtd.enable = true;
    spiceUSBRedirection.enable = true;
  };

  time.timeZone = "Europe/London";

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
        layout = "us";
        variant = "";
      };

      videoDrivers = [ "amdgpu" ];
    };

    getty.autologinUser = "elisauco";
    pipewire.pulse.enable = true;
    blueman.enable = true;
    gvfs.enable = true;
  };

  users.users.elisauco = {
    isNormalUser = true;
    description = "elisauco";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" "render" ];
  };

  nixpkgs.config.allowUnfree = true;

  users.defaultUserShell = pkgs.zsh;

  programs = {
    
    virt-manager.enable = true;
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
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
  };

  environment = {
    systemPackages = with pkgs; [
      nano
      wget
      git
      rsync
      tmux
      rocmPackages.rocm-smi
      rocmPackages.amdsmi
      gcc
      lm_sensors
    ] ++ [
      (pkgsUnstable.llama-cpp.override {
        cudaSupport = false;
        rocmSupport = true;
      })
    ];

    sessionVariables = {
      ROCR_VISIBLE_DEVICES = "0";
    };
  };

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
