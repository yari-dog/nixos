{
  description = "flake config";

  inputs = {
    nixpkgs.url = "nixpkgs/nixpkgs-unstable";
    home-manager.url = "github:nix-community/home-manager";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nixpkgs-xr.url = "github:nix-community/nixpkgs-xr";
    nixos-xivlauncher-rb.url = "github:The1Penguin/nixos-xivlauncher-rb";
    zen-browser.url = "github:youwen5/zen-browser-flake";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
    stylix.url = "github:nix-community/stylix";
    nixvim.url = "github:nix-community/nixvim";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    wayland-pipewire-idle-inhibit.url = "github:rafaelrc7/wayland-pipewire-idle-inhibit";
    noctalia.url = "github:noctalia-dev/noctalia";
    nixcord.url = "github:4evy/nixcord";
  };
  outputs =
    inputs@{
      self,
      nixpkgs,
      nixpkgs-xr,
      home-manager,
      nixos-hardware,
      nixos-xivlauncher-rb,
      zen-browser,
      stylix,
      nixvim,
      nix-flatpak,
      wayland-pipewire-idle-inhibit,
      noctalia,
      nixcord,
    }:
    {
      nixosConfigurations = (
        import ./hosts {
          inherit (nixpkgs) lib;
          inherit
            inputs
            nixpkgs
            nixpkgs-xr
            home-manager
            nixos-hardware
            nixos-xivlauncher-rb
            zen-browser
            stylix
            nixvim
            nix-flatpak
            wayland-pipewire-idle-inhibit
            noctalia
            nixcord
            ;
        }
      );
    };
}
