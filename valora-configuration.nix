{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    # If you want to use modules from other flakes (such as nixos-hardware):
    # inputs.hardware.nixosModules.common-cpu-amd
    # inputs.hardware.nixosModules.common-ssd
    ./valora-hardware-configuration.nix
    ./common.nix
  ];

  networking.hostName = "valora";

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Sveltekit dev environment
  programs.nix-ld.enable = true; # Allow to execute npm programs
  environment = {
    systemPackages = with pkgs; [
      vscode
      nodejs_26
      google-chrome
      typescript-go # Neovim LSP
    ];
  };
}
