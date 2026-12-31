{
    self,
    config,
    pkgs,
    inputs,
    lib,
    ...
}: let
    dots = "${./conf}";
in {
    # Define a user account. Don't forget to set a password with ‘passwd’.
    imports = [
        (lib.mkAliasOptionModule [ "hj" ] [ "hjem" "users" "oyu" ])
    ];

    users.users."oyu" = {
        isNormalUser = true;
        description = "cat w. computer";
        extraGroups = [ "networkmanager" "wheel" ];
    };

    hjem = {
        extraModules = [ ../modules/home ];
        clobberByDefault = true;
        specialArgs = { inherit inputs; };

        users.oyu = {
            user = "oyu";
            directory = "/home/oyu";
            pronouns = "he/him";
            impure = {
                enable = true;
                dotsDir = dots;
                dotsDirImpure = "/etc/nixos/users/conf";
            };
            packages = with pkgs; [
                prismlauncher
                steam
                gamescope
                equibop
                spotify
                (wrapOBS {
                    plugins = with obs-studio-plugins; [];
                })
                mpv
                nicotine-plus
                gimp
                krita
                kdePackages.kolourpaint
                ripgrep
                bat
                picard
                (callPackage ./scripts/organize-music.nix {})
                wl-clipboard
                btop
                alejandra
                restic
                kdePackages.kdenlive
                (python3.withPackages (python-pkgs: with python-pkgs; [
                    psutil
                ]))
                godot
                blender
            ];
            files = {
                ".gitconfig".source = dots + "/.gitconfig";
                ".config/quickshell".source = dots + "/quickshell";
                ".config/hypr/xdph.conf".source = dots + "/hypr/xdph.conf";
                ".config/hypr/hyprpaper.conf".source = dots + "/hypr/hyprpaper.conf";
                ".config/hypr/hyprlock.conf".source = dots + "/hypr/hyprlock.conf";
                ".config/hypr/hyprland.conf".source = dots + "/hypr/hyprland.conf";
                ".config/hypr/hypridle.conf".source = dots + "/hypr/hypridle.conf";
                ".config/nvim".source = dots + "/nvim";
            };
            cfg.modules.home = {
                programs.beer.enable = true;
                hyprland.enable = true;
            };
        };
    };
}
