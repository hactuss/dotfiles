{my-variables, ...}: {
  allMachineModules = map (module: my-variables.modulesPath + "/${module}") [
    "programs/dolphin"
    #"programs/ghostty"
    "utils/git"
    #"programs/librewolf"
    "system/noctalia"
    "system/fonts"
    "system/nix"
    #"programs/obsidian"
    "services/openssh"
    "system/swaylock"

    "system/ly"
    # "utils/lazygit"
    "system/niri"
    "programs/neovim"
    "programs/kdeconnect"
    "services/tailscale"
    "utils/disk/udisk"
    "utils/disk/gparted"
  ];
  desktopUtils = map (module: my-variables.modulesPath + "/utils" + "/${module}") [
    "home_inbox"
  ];
  desktopPrograms = map (module: my-variables.modulesPath + "/programs" + "/${module}") [
    "steam"
    "obs"
    "winboat"
    #"davinci-resolve"
    #"anki" # "lmms"
  ];
  desktopSystem = map (module: my-variables.modulesPath + "/system" + "/${module}") [
    "hjem"
  ];
  desktopServices = map (module: my-variables.modulesPath + "/services" + "/${module}") [
    "samba"
    "jellyfin"
    # "navidrome"
    # "syncthing"
    # "xmrig"
    "docker"
  ];

  thinkpadSystem = map (module: my-variables.modulesPath + "/system" + "/${module}") [
    "auto-cpufreq"
    "upower"
    "hjem"
  ];
  thinkpadPrograms = map (module: my-variables.modulesPath + "/programs" + "/${module}") [];
  thinkpadServices = map (module: my-variables.modulesPath + "/services" + "/${module}") [
<<<<<<< HEAD
    # "syncthing"
=======
    # "syncthing
    # "freshrss"
>>>>>>> e09fae0 (freshrrs)
  ];
  thinkpadUtils = map (module: my-variables.modulesPath + "/utils" + "/${module}") [];
}
