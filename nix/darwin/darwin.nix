{
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    ../modules/yabai.nix
    ../modules/skhd.nix
    inputs.home-manager.darwinModules.home-manager
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  # Expose the unstable channel as `pkgs.unstable.<name>` for packages that are
  # not in the 26.05 release yet.
  nixpkgs.overlays = [
    (final: prev: {
      unstable = import inputs.nixpkgs-unstable {
        inherit (prev.stdenv.hostPlatform) system;
        config.allowUnfree = true;
      };
    })
  ];

  nix = {
    package = pkgs.nix;
    settings = {
      "extra-experimental-features" = [
        "nix-command"
        "flakes"
      ];
    };
    optimise = {
      automatic = true;
    };
    gc = {
      automatic = true;
      options = "--delete-older-than 7d";
    };
  };

  system.primaryUser = "maex";
  system.stateVersion = 6;

  system.keyboard.enableKeyMapping = true;
  system.keyboard.remapCapsLockToEscape = true;

  system.defaults = {
    controlcenter = {
      BatteryShowPercentage = true;
      Bluetooth = true;
      FocusModes = true;
      NowPlaying = false;
    };

    dock = {
      autohide = true;
      mru-spaces = false;
      wvous-br-corner = 1;
    };
    finder = {
      AppleShowAllExtensions = true;
      AppleShowAllFiles = true;
      FXEnableExtensionChangeWarning = false;
      CreateDesktop = false;
      ShowPathbar = true;
      ShowStatusBar = true;
      _FXShowPosixPathInTitle = true;
    };
    SoftwareUpdate.AutomaticallyInstallMacOSUpdates = true;

    # Mission Control "Switch to Desktop 1-9" = ctrl+alt+cmd+N (skhd fallback when yabai SA is unavailable)
    CustomUserPreferences."com.apple.symbolichotkeys".AppleSymbolicHotKeys =
      let
        keyCodes = [
          18
          19
          20
          21
          23
          22
          26
          28
          25
        ];
        mkHotKey = i: {
          name = toString (118 + i);
          value = {
            enabled = true;
            value = {
              parameters = [
                (49 + i)
                (builtins.elemAt keyCodes i)
                1835008
              ];
              type = "standard";
            };
          };
        };
      in
      builtins.listToAttrs (map mkHotKey (builtins.genList (x: x) 9));
  };

  system.activationScripts.postActivation.text = ''
    sudo -u maex /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
  '';

  # vscode
  nixpkgs.config.allowUnfree = true;

  programs = {
    zsh = {
      # Create /etc/zshrc that loads the nix-darwin environment.
      # Very important. Only once this is activated do you get a shell with everything set up.
      enable = true;
    };

    fish = {
      # Hook fish into global config as well, else might run into problems like
      # https://wiki.nixos.org/wiki/Fish#Running_fish_interactively_with_zsh_as_system_shell_on_darwin
      # and
      # https://discourse.nixos.org/t/using-fish-interactively-with-zsh-as-the-default-shell-on-macos/48402
      enable = true;
    };

    bash = {
      # Some tools might have `/bin/bash` hard-coded, so help get Nix into those.
      enable = true;
    };
  };

  environment.systemPackages = [
    pkgs.brave
    pkgs.vscode
    pkgs.alacritty
    pkgs.pinentry_mac
    pkgs.firefox
    pkgs.obsidian
  ]
  ++ (import ../modules/common-packages.nix { inherit pkgs; });

  fonts = {
    packages = [
      pkgs.nerd-fonts.symbols-only
      pkgs.nerd-fonts.space-mono
    ];
  };

  homebrew = {
    enable = true;

    onActivation = {
      cleanup = "zap";
    };

    taps = [
      "homebrew/cask"
    ];

    casks = [
      "portfolioperformance"
      "zoom"
      "spotify"
      "slack"
      "bitwarden"
      "google-chrome"
    ];
  };

  home-manager.users.maex = import ../home-manager.nix;

  users.users.maex = {
    home = "/Users/maex";
    shell = pkgs.zsh;
  };
}
