{ config, pkgs, pkgs-unstable, inputs, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };
    kernelPackages = pkgs.linuxPackages_latest; # Use latest kernel
    extraModulePackages = with config.boot.kernelPackages; [amneziawg];
  };
  
  networking = {hostName = "nixos"; networkmanager.enable = true;};
  
  hardware = {bluetooth.enable = false; graphics.enable = true;};

  users.users."rusu" = {
    isNormalUser = true;
    home = "/home/rusu";
    description = "rusu";
    extraGroups = [ "networkmanager" "wheel" "gamemode" ];
  };

  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    # pkgs-unstable.cinnamon
    kitty
    fastfetch
	  helix
	  vivaldi
	  krita
	  amneziawg-tools
  ];
  
  environment.shells = with pkgs; [fish]; users.defaultUserShell = pkgs.fish;
  # environment.pantheon.excludePackages = with pkgs; [pkgs.pantheon.elementary-mail]; 
  
  fonts.packages = with pkgs; [noto-fonts-cjk-serif];
  
  programs = {
    fish = {
      enable = true;
      loginShellInit = "";
    };
    steam.enable = true;
    gamemode.enable = true;  
  };

  security = {
    sudo.extraRules = [{
      users = [ "rusu" ];
      commands = [
        # command = "/run/current-system/sw/bin/tlp";
        { command = "/run/current-system/sw/bin/awg-quick up fi";   options = [ "NOPASSWD" ]; }
        { command = "/run/current-system/sw/bin/awg-quick down fi"; options = [ "NOPASSWD" ]; }
      ];
    }];
  };
  services = {
      displayManager.ly.enable = true;
    xserver = {
      # enable = true;
      desktopManager.cinnamon.enable = true;
    };
    # desktopManager.wantheon = {
      # enable = true;
      # wingpanel-with-indicators.override {
      #   useDefaultIndicators = false;
      #   indicators = specialListOfIndicators;
      # };
      # extraSwitchboardPlugs = true;
    # };
    gvfs.enable = true;
    fprintd.enable = true;
    tlp = {
      enable = false;
      settings = {
        CPU_SCALING_GOVERNOR_ON_AC = "balance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
        CPU_ENERGY_PERF_POLICY_ON_AC = "balance";
        CPU_MIN_PERF_ON_AC = 0;         CPU_MAX_PERF_ON_AC = 100;
        CPU_MIN_PERF_ON_BAT = 0;        CPU_MAX_PERF_ON_BAT = 20;
        START_CHARGE_THRESH_BAT0 = 79;  STOP_CHARGE_THRESH_BAT0 = 80;
      };
    };
    upower.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    }; 
  };

  fileSystems."/mnt/nas" = {
  device = "//192.168.0.100/storage";
  fsType = "cifs";
  options = [
    "credentials=/home/rusu/smb-secrets"
    "uid=1000" "gid=100"
    "x-systemd.automount" "noauto" "nofail"
    "x-systemd.idle-timeout=60"
    ];
  };
  
  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  system.stateVersion = "26.11";
  nix.settings.experimental-features = ["nix-command" "flakes"];
}
