{ system, pkgs }:

{
  description = "Umbriel Wayland compositor";

  nix_flakes.umbriel = {
    # Cachix branch: latest commit CI has prebuilt x86_64/aarch64 binaries for.
    url = "github:noctalia-dev/umbriel";
    ref = "cachix";
    nixos_module = true;
  };

  nix_packages = [
    "noctalia"
    "xdg-desktop-portal-umbriel"
  ];

  nixos = {
    config = ''
      { ... }:
      {
        programs.umbriel.enable = true;

        # kineticwe-dev sets a global portal default of kde (common), which
        # otherwise shadows the umbriel portal package's own config; route
        # FileChooser through luciole with gtk as fallback.
        xdg.portal.config.umbriel = {
          default = [ "umbriel" "gtk" ];
          "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
        };

        nix.settings = {
          extra-substituters = [ "https://umbriel.cachix.org" ];
          extra-trusted-public-keys = [
            "umbriel.cachix.org-1:JfNq/2yg2S6D6z4Z2dVSZrZlDPQTKtexB6GAVLD98nw="
          ];
        };
      }
    '';
  };
}
