# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos-btw"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Bucharest";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ro_RO.UTF-8";
    LC_IDENTIFICATION = "ro_RO.UTF-8";
    LC_MEASUREMENT = "ro_RO.UTF-8";
    LC_MONETARY = "ro_RO.UTF-8";
    LC_NAME = "ro_RO.UTF-8";
    LC_NUMERIC = "ro_RO.UTF-8";
    LC_PAPER = "ro_RO.UTF-8";
    LC_TELEPHONE = "ro_RO.UTF-8";
    LC_TIME = "ro_RO.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Enable Flatpak
  services.flatpak.enable = true;
  
  # Enable Steam
  programs.steam.enable = true;

  # Enable polkit
  security.polkit.enable = true;

  # Enable Niri & DMS
  programs.dms-shell.enable = false;
  programs.niri.enable = false;
  systemd.user.services.niri-flake-polkit.enable = false;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."titus" = {
    isNormalUser = true;
    description = "titus";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = false;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim 
    wget
    p7zip
    android-tools
    bat
    btop
    cabextract
    dex
    fastfetch
    fzf
    git
    go
    gum
    jq
    lsof
    lua
    luajit
    luarocks
    nodejs
    ripgrep
    rsync
    shellcheck
    tldr 
    tree
    unzip
    xsettingsd
    lxappearance
    nwg-look
    xdg-user-dirs
    kdePackages.qtstyleplugin-kvantum
    qt6Packages.qt6ct
    google-chrome
    discord
    flameshot
    gimp
    localsend
    neovide
    neovim
    pavucontrol
    vscode
    xarchiver
    zenity
    zed-editor
    lutris
    lunar-client
    ffmpeg
    mpg123
    jack2
    portaudio
    noto-fonts-color-emoji
    liberation_ttf
    nerd-fonts.meslo-lg
    pciutils
    usbutils
    parted
    nitch
    filezilla
    heroic
    gruvbox-plus-icons
    kitty
    fishPlugins.tide
    emacs
    gparted
    ntfs3g
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Auto Delete Generations  
    nix.gc = { 
      automatic = true;
      dates = "2d";
      options = "--delete-older-than 7d";
    };
  # Enable OpenGL
    hardware.graphics.enable = true;
  
  # Running Non Nix Executables
    programs.nix-ld.enable = true;
    programs.nix-ld.libraries = with pkgs; [
  stdenv.cc.cc
  zlib
  glib
  
  # Required X11 & Graphics libraries for winit binaries
  libx11
  libxcursor
  libxrandr
  libxi
  libxkbcommon
 
  # OpenGL 
  libGL  
];

  # Fish Shell and Tide
    users.users.titus.shell = pkgs.fish;

    programs.fish = {
      enable = true;

    };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
