{ pkgs, ... }:
{
  programs.noctalia = {
    enable = true;
  };

  home.packages = with pkgs; [
    slurp
    hyprpicker
    tesseract
    imagemagick
    zbar
    qrencode
    wl-screenrec
  ];
}
