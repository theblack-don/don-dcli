{ pkgs, system }:

{
  description = "dcli-managed static dotfiles for nixtop";

  # Explicit mappings only. Runtime state and secrets stay in the live
  # ~/.config directories and are never linked into this module.
  dotfiles = [
    # Whole-directory configs that are static in normal use.
    { source = "dotfiles/fastfetch"; target = "~/.config/fastfetch"; }
    { source = "dotfiles/ghostty"; target = "~/.config/ghostty"; }
    { source = "dotfiles/zed"; target = "~/.config/zed"; }
    { source = "dotfiles/tuios"; target = "~/.config/tuios"; }
    { source = "dotfiles/veadotube"; target = "~/.config/veadotube"; }
    { source = "dotfiles/noctalia"; target = "~/.config/noctalia"; }
    { source = "dotfiles/noctalia-kwe"; target = "~/.config/noctalia-kwe"; }
    { source = "dotfiles/fifine-control-deck"; target = "~/.config/fifine-control-deck"; }

    # fish: static files only; fish_variables and generated conf.d stay live.
    { source = "dotfiles/fish/config.fish"; target = "~/.config/fish/config.fish"; }
    { source = "dotfiles/fish/conf.d/user.fish"; target = "~/.config/fish/conf.d/user.fish"; }
    { source = "dotfiles/fish/conf.d/nix.fish"; target = "~/.config/fish/conf.d/nix.fish"; }
    { source = "dotfiles/fish/conf.d/rustup.fish"; target = "~/.config/fish/conf.d/rustup.fish"; }
    { source = "dotfiles/fish/functions"; target = "~/.config/fish/functions"; }
    { source = "dotfiles/fish/completions"; target = "~/.config/fish/completions"; }

    # kitty: generated current/cosmic theme files stay live.
    { source = "dotfiles/kitty/kitty.conf"; target = "~/.config/kitty/kitty.conf"; }
    { source = "dotfiles/kitty/dank-tabs.conf"; target = "~/.config/kitty/dank-tabs.conf"; }
    { source = "dotfiles/kitty/dank-theme.conf"; target = "~/.config/kitty/dank-theme.conf"; }
    { source = "dotfiles/kitty/scripts"; target = "~/.config/kitty/scripts"; }
    { source = "dotfiles/kitty/sessions"; target = "~/.config/kitty/sessions"; }
    { source = "dotfiles/kitty/themes"; target = "~/.config/kitty/themes"; }

    # qutebrowser: static config only. autoconfig.yml, quickmarks, bookmarks,
    # qsettings and generated noctalia colors stay live.
    { source = "dotfiles/qutebrowser/config.py"; target = "~/.config/qutebrowser/config.py"; }
    { source = "dotfiles/qutebrowser/userscripts/qute-bitwarden"; target = "~/.config/qutebrowser/userscripts/qute-bitwarden"; }

    # Nemo bookmarks only; preferences live in dconf.
    { source = "dotfiles/gtk-3.0/bookmarks"; target = "~/.config/gtk-3.0/bookmarks"; }

    # OBS: static profile files only. service.json, scenes, plugin_config,
    # logs and profiler data stay live.
    { source = "dotfiles/obs-studio/user.ini"; target = "~/.config/obs-studio/user.ini"; }
    # themes/ only holds the matugen-generated matugen.obt (gitignored); absent on fresh checkouts.
    # { source = "dotfiles/obs-studio/themes"; target = "~/.config/obs-studio/themes"; }
    { source = "dotfiles/obs-studio/basic/profiles/169/basic.ini"; target = "~/.config/obs-studio/basic/profiles/169/basic.ini"; }
    { source = "dotfiles/obs-studio/basic/profiles/169/streamEncoder.json"; target = "~/.config/obs-studio/basic/profiles/169/streamEncoder.json"; }
    { source = "dotfiles/obs-studio/basic/profiles/219/basic.ini"; target = "~/.config/obs-studio/basic/profiles/219/basic.ini"; }
    { source = "dotfiles/obs-studio/basic/profiles/219/streamEncoder.json"; target = "~/.config/obs-studio/basic/profiles/219/streamEncoder.json"; }
    { source = "dotfiles/obs-studio/basic/profiles/219/recordEncoder.json"; target = "~/.config/obs-studio/basic/profiles/219/recordEncoder.json"; }

    # Kineticwe: static settings only. kineticwe.kwe and the generated
    # keybind files are runtime state, like KDE state files, sessions and
    # output/EDID config.
    { source = "dotfiles/kineticwe/appearance.kwe"; target = "~/.config/kineticwe/appearance.kwe"; }
    # decoration.colors is matugen-generated (gitignored); absent on fresh checkouts.
    # { source = "dotfiles/kineticwe/decoration.colors"; target = "~/.config/kineticwe/decoration.colors"; }
    { source = "dotfiles/kineticwe/kinetic-settings.kwe"; target = "~/.config/kineticwe/kinetic-settings.kwe"; }
    { source = "dotfiles/kineticwe/rules.kwe"; target = "~/.config/kineticwe/rules.kwe"; }
    { source = "dotfiles/kineticwe/lsfg-vk/conf.toml"; target = "~/.config/kineticwe/lsfg-vk/conf.toml"; }

    # Herdr: static config and main-hx layout state/theme/mods. Logs, sockets,
    # session state and snapshots, and generated colours
    # (noctalia-colors.toml) stay live.
    { source = "dotfiles/herdr/config.toml"; target = "~/.config/herdr/config.toml"; }
    { source = "dotfiles/herdr-app/settings.json"; target = "~/.config/herdr-app/settings.json"; }
    { source = "dotfiles/herdr-app/keys.json"; target = "~/.config/herdr-app/keys.json"; }
    { source = "dotfiles/herdr-app/themes/atom-one-dark.json"; target = "~/.config/herdr-app/themes/atom-one-dark.json"; }
    { source = "dotfiles/herdr-app/themes/win98.json"; target = "~/.config/herdr-app/themes/win98.json"; }
    { source = "dotfiles/herdr-app/layouts/main.json"; target = "~/.config/herdr-app/layouts/main.json"; }
    { source = "dotfiles/herdr-app/layouts/main-hx.json"; target = "~/.config/herdr-app/layouts/main-hx.json"; }
    { source = "dotfiles/herdr-app/layouts/terminals.json"; target = "~/.config/herdr-app/layouts/terminals.json"; }
    { source = "dotfiles/herdr-app/layouts/win98.json"; target = "~/.config/herdr-app/layouts/win98.json"; }
    { source = "dotfiles/herdr-app/layouts/win98.svg"; target = "~/.config/herdr-app/layouts/win98.svg"; }

    # Herdr main-hx layout: click/theme state, theme and custom mods.
    { source = "dotfiles/herdr-app/layouts/.state"; target = "~/.config/herdr-app/layouts/.state"; }
    { source = "dotfiles/herdr-app/themes/noctalia.json"; target = "~/.config/herdr-app/themes/noctalia.json"; }
    { source = "dotfiles/herdr-app/mods/my-spaces"; target = "~/.config/herdr-app/mods/my-spaces"; }
    { source = "dotfiles/herdr-app/mods/my-files"; target = "~/.config/herdr-app/mods/my-files"; }
    { source = "dotfiles/herdr-app/mods/my-changes"; target = "~/.config/herdr-app/mods/my-changes"; }
    { source = "dotfiles/herdr-app/mods/my-menu"; target = "~/.config/herdr-app/mods/my-menu"; }

    # Umbriel: whole config dir mapped; noctalia.toml is generated theme colors.
    { source = "dotfiles/umbriel"; target = "~/.config/umbriel"; }
  ];
}
