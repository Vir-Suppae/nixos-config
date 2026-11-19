{ pkgs, inputs, ... }:
{
  users.users."vir-suppae" = {
    packages = with pkgs; [
      brave
      # fastfetch
      (inputs.wrappers.lib.wrapPackage [ {inherit pkgs;} (
          { ... }: {
            inherit pkgs;

            package = pkgs.fastfetch;

            flags = {
              "-c" = "${./configs/fastfetch.jsonc}";
            };
          })])
      eza
      ripgrep
      fd
      bat
      gh
      brightnessctl
      spotify-player
      blender
      rclone
      libresprite
      tiled
      swaybg
      luakit
      blockbench
      wayland-utils
      wl-clipboard
      cliphist
      grim
      slurp
      swappy
      mako
      wev
      nixd
      inkscape
      pinta
      imagemagick
      fzf
      btop
      ffmpeg
      _7zz
      wayland-scanner
    ];
  };
}
