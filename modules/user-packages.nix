{ pkgs, inputs, ... }:
{
  users.users."vir-suppae" = {
    packages = with pkgs; [
      brave
      fastfetch
      eza
      ripgrep
      fd
      gh
      brightnessctl
      spotify-player
      blender
      rclone
      libresprite
      tiled
      swaybg
      blockbench
      nixd
      inkscape
      pinta
      imagemagick
      fzf
      btop
      ffmpeg
      _7zz
    ];
  };
}
