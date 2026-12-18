{ config, pkgs, ... }:
{
  imports = [./hardware-configuration.nix];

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
    fastfetch
	  helix
	  vivaldi
	  krita
	  amneziawg-tools
	  efibootmgr
  ];
  
  environment.shells = with pkgs; [fish]; users.defaultUserShell = pkgs.fish;

  fonts.packages = with pkgs; [nerd-fonts.terminess-ttf noto-fonts-cjk-serif];
  
  programs = {
    fish = {
      enable = true;
      loginShellInit = "";
    };
    steam.enable = true;
    gamemode.enable = true;  
  };

  security = {
    rtkit.enable = true;
    sudo.extraRules = [{
      users = [ "rusu" ];
      commands = [{ command = "/run/current-system/sw/bin/tlp"; options = [ "NOPASSWD" ]; }];
    }];
  };
  services = {
    desktopManager.pantheon.enable = true;
    xserver = {
      enable = true;
    };
    fprintd.enable = true;
    tlp = {
      enable = false;
      settings = {
        CPU_SCALING_GOVERNOR_ON_AC = "balance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
        CPU_ENERGY_PERF_POLICY_ON_AC = "balance";

        CPU_MIN_PERF_ON_AC = 0;
        CPU_MAX_PERF_ON_AC = 100;
        CPU_MIN_PERF_ON_BAT = 0;
        CPU_MAX_PERF_ON_BAT = 20;

        START_CHARGE_THRESH_BAT0 = 79; # 79 and below it starts to charge
        STOP_CHARGE_THRESH_BAT0 = 80; # 80 and above it stops charging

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
    dbus.enable = true;
    gnome.gnome-keyring.enable = true;  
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
