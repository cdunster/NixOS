# Any system-specific configuration can go here.
{ inputs, ... }: {
  imports = [
    ./hardware-configuration.nix
    inputs.nixos-hardware.nixosModules.framework-13-7040-amd
  ];

  # Workaround for "VirtualBox can't enable the AMD-V extension. Please disable the KVM kernel extension, recompile your kernel and reboot (VERR_SVM_IN_USE)."
  boot.kernelParams = [ "kvm.enable_virt_at_load=0" ];

  # Enable Bluetooth support
  hardware.bluetooth.enable = true;

  # Enable fingerprint reader support
  services.fprintd.enable = true;

  # Don't try fingerprint authentication for pkexec/polkit as there is no
  # prompt so it looks like it's hanging for 30 seconds until the timeout
  security.pam.services.polkit-1.fprintAuth = false;

  # Enable touchpad support
  services.libinput.enable = true;

  hostOptions = {
    bootloader = "lanzaboote";
    display.desktopEnvs.niri.enable = true;
    docker.enable = true;
    tailscale.enable = true;
    devTools = {
      cpp.enable = true;
      dart.enable = true;
      go.enable = true;
      godot.enable = true;
      lua.enable = true;
      nix.enable = true;
      python.enable = true;
      rust.enable = true;
      typst.enable = true;
      web.enable = true;
    };
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "23.11"; # Did you read the comment?
}
