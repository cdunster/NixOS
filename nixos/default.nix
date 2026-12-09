{ pkgs, ... }: {
  imports = [
    ./audio.nix
    ./bootloader.nix
    ./desktop-envs
    ./display-managers.nix
    ./docker.nix
    ./networking.nix
    ./programs.nix
    ./services.nix
    ./fonts.nix
    ./tailscale.nix
    ./time-and-locale.nix
    ./udev
  ];

  config = {
    # Allow proprietary/unfree packages to be installed
    nixpkgs.config.allowUnfree = true;

    # Nix configuration
    nix = {
      # Set nixpkgs version to the latest unstable version
      package = pkgs.nixVersions.latest;

      # Extra lines to be added to /etc/nix/nix.conf
      settings = {
        experimental-features = [ "nix-command" "flakes" ];
        keep-outputs = true;
        keep-derivations = true;
        download-buffer-size = 524288000; # 500MiB

        substituters = [
          # Use the new NixOS official binary cache (currently in beta)
          "https://aseipp-nix-cache.freetls.fastly.net"
        ];
      };

      # System garbage collection to free-up space
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 14d --delete-old";
      };
    };
  };
}
