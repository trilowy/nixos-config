{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    # If you want to use modules from other flakes (such as nixos-hardware):
    # inputs.hardware.nixosModules.common-cpu-amd
    # inputs.hardware.nixosModules.common-ssd
    ./titania-hardware-configuration.nix
    ./common.nix
  ];

  networking.hostName = "titania";

  # Nvidia RTX 3070
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;

  # Gaming
  programs = {
    steam.enable = true;
  };

  # 3D printing
  environment = {
    systemPackages = with pkgs; [
      # bambu-studio # FIXME: bambu-studio fails to build in 26.05 but not 25.11
      freecad
    ];
  };

  # VirtualBox
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "trilowy" ];
  # Fix "VirtualBox can't operate in VMX root mode"
  boot.kernelParams = [ "kvm.enable_virt_at_load=0" ];
}
