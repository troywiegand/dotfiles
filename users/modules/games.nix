{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    superTuxKart
    prismlauncher
    archipelago
    mindustry
    airshipper # game launcher for veloren
    lutris
  ];
}
