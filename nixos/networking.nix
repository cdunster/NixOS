{ pkgs, lib, ... }: {
  config = {
    # Manage networks with networkmanager.
    networking.networkmanager = {
      enable = lib.mkDefault true;

      # Enable OpenVPN support.
      plugins = with pkgs; [
        networkmanager-openvpn
      ];
    };

  };
}
