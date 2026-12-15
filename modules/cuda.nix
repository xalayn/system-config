{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    linuxPackages.nvidia_x11
    # cudatoolkit
  ];

  # nixpkgs.config.cudaSupport (configuration.nix) builds packages with CUDA,
  # and cache.nixos.org has none of those builds, so without this cache they
  # compile locally (PyTorch, for Open WebUI, takes hours). This puts it in
  # /etc/nix/nix.conf for all builds; the top-level flake.nix's nixConfig
  # lists it too, so the first rebuild uses it before this is in place.
  nix.settings = {
    substituters = [ "https://cache.nixos-cuda.org" ];
    trusted-public-keys = [ "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=" ];
  };
}
