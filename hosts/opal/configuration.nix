# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).
{
  pkgs,
  inputs,
  my-variables,
  ...
}: {
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    # /etc/nixos/hardware-configuration.nix
    inputs.home-manager.nixosModules.default
    # (inputs.import-tree ./boot)
  ];
  boot = {
    loader = {
      limine.enable = true;
      efi.canTouchEfiVariables = true;
      limine.style.wallpaperStyle = "centered";
    };
  };
  networking = {
    hostName = my-variables.thinkpadName; # Define your hostname.
    wireless.enable = true; # Enables wireless support via wpa_supplicant.
    # Enable networking
    networkmanager.enable = true;
    firewall.allowPing = true;
    # Open ports in the firewall.
    firewall = {
      enable = true;
      allowedTCPPorts = [
        139
        445
        4533
      ];
      allowedUDPPorts = [
        137
        138
        4533
      ];
    };
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
  # system.stateVersion = "25.05";

  hardware = {
    trackpoint.enable = true;
    enableAllHardware = true;
    bluetooth.enable = true;
  };

  # Set your time zone.
  time.timeZone = my-variables.timezone;
  # Select internationalisation properties.
  i18n.defaultLocale = "de_DE.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  #services.desktopManager.gnome.enable = true;
  # Configure console keymap
  console.keyMap = "de";

  # Enable CUPS to print documents.
  #services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    jack.enable = true;
    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    # media-session.enable = true;
  };
  security.polkit.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."${my-variables.username}" = {
    shell = pkgs.bash;
    isNormalUser = true;
    description = "${my-variables.username}";
    extraGroups = [
      "networkmanager"
      "wheel"
      "users"
      "samba"
    ];
  };
  environment.sessionVariables = {
    NH_FLAKE = "/home/${my-variables.username}/dotfiles";
    NIXOS_OZONE_WL = "1";
    DEFAULT_BROWSER = "${pkgs.librewolf}/bin/librewolf";
    LANG = "de_DE.UTF-8";
  };
  environment.systemPackages = with pkgs; [
    ((pkgs.ffmpeg-full.override {withUnfree = true;}).overrideAttrs (_: {
      doCheck = false;
    }))
    # alacritty
    # alsa-utils
    # anki
    # anki-sync-server
    # autotiling-rs
    # brightnessctl
    # cava
    # cbonsai
    # cli
    # cmatrix
    # cowsay
    # deadnix
    # discord
    # dzen2
    # eww
    # exif
    # exiftool
    # figlet
    # filemanagers choice
    # firefox
    # foremost
    # fortune
    # fun stuff
    # giada
    # gnome-tweaks
    # gparted
    # grim # screenshot functionality
    # GUI apps
    # hollywood
    # krita
    # lemonbar
    # libnotify
    # libreoffice
    # lix
    # mako # notification system developed by swaywm maintainer
    # mdr
    # metadata
    # metasploit
    # misc
    # nautilus
    # nemo
    # neovim
    # netcat
    # networkmanager
    # nh
    # nixfmt
    # nixfmt-tree
    # nmap
    # nnn
    # obs-studio
    # onefetch
    # other
    # papirus-nord
    # pavucontrol
    # pcmanfm
    # pcmanfm-qt
    # peaclock
    # pnpm
    # polybarFull
    # presenterm
    # pscircle
    # sl
    # slurp # screenshot functionality
    # speedtest
    # spotify
    # spotify-cli-linux
    # tetris
    # udev
    # vivaldi
    # vlc
    # waybar
    # waypaper
    # wget
    # wine
    # zlib
    alejandra
    blueman
    btop
    cbonsai
    cmake
    cmatrix
    cowsay
    curl
    dysk
    fastfetch
    fastfetch
    feh
    flameshot
    fuzzel
    ghostty
    hardinfo2
    hollywood
    librewolf
    lsd
    ly
    mpv
    nnn
    obsidian
    openssl
    powerstat
    puddletag
    ripgrep
    screenfetch
    stow
    swaybg
    tree
    unrar
    wl-clipboard # wl-copy and wl-paste for copy/paste from stdin / stdout
    xwayland-satellite
    yt-dlp
    zed-editor
  ];

  #[ Laptop  power settings]

  # List packages installed in system profile. To search, run:
  services.logind.settings.Login = {
    HandleLidSwitch = "lock";
    HandleLidSwitchExternalPower = "lock";
    HandleLidSwitchDocked = "ignore";
  };
  # one of "ignore", "poweroff", "reboot", "halt", "kexec", "suspend", "hibernate", "hybrid-sleep", "suspend-then-hibernate", "lock"  home-manager = {
  services.tlp = {
    enable = false;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";

      CPU_MIN_PERF_ON_AC = 0;
      CPU_MAX_PERF_ON_AC = 100;
      CPU_MIN_PERF_ON_BAT = 0;
      CPU_MAX_PERF_ON_BAT = 20;

      # Optional helps save long term battery health
      START_CHARGE_THRESH_BAT0 = 40; # 40 and below it starts to charge
      STOP_CHARGE_THRESH_BAT0 = 80; # 80 and above it stops charging
    };
  };
  services.thermald.enable = true;
  powerManagement.enable = true;
  powerManagement.powertop.enable = true;
  services.auto-cpufreq.enable = true;
  services.auto-cpufreq.settings = {
    battery = {
      governor = "powersave";
      turbo = "never";
    };
    charger = {
      governor = "performance";
      turbo = "auto";
    };
  };
  # [Swap]
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024; # 16 GiB
    }
  ];
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
  /*
  home-manager = {
    extraSpecialArgs = {
      inherit inputs;
      inherit my-variables;
    };
    users = {
      "${my-variables.username}" = import ./home.nix;
    };
    };
  */
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  programs.mtr.enable = true;
}
