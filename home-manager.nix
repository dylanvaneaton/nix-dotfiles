{ pkgs, inputs, ... }:

{
  imports = [ inputs.home-manager.nixosModules.default ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.dylan = { pkgs, ... }: {

      home.packages = with pkgs; [
        gnomeExtensions.dash-to-dock
        gnomeExtensions.forge
        gnome-tweaks
        trash-cli
        vim
        ghostty
        starship
        vscode
        nixfmt
        discord
        spotify
        devenv
        nixd
        dbeaver-bin
        nodejs
        pnpm
        bun
        bruno
        obsidian
        imagemagick
        dig
        obs-studio
	      remmina
        freerdp
        dolphin-emu
        _7zz
        prismlauncher
      ];

      programs.bash = {
        enable = true;
        initExtra = ''
          eval "$(starship init bash)"
          alias ssh="ghostty +ssh --"
        '';
      };

      programs.git = {
        enable = true;
        settings = {
          user.name = "dylan";
          user.email = "dylanvaneaton@gmail.com";
        };
      };

      dconf.settings = {
        "org/gnome/desktop/sound" = {
          event-sounds = false;
        };
        "org/gnome/desktop/wm/preferences" = {
          focus-mode = "sloppy";
        };
      };

      xsession = {
        enable = true;
        windowManager.command = "gnome-shell";
      };

    };

  backupCommand = "${pkgs.trash-cli}/bin/trash-put";
};
}
