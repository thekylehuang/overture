{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    blender
    ffmpeg
    ghostty-bin
    imagemagick
    just
    mesa
    nixd
    nmap
    prismlauncher
    qemu
    ripgrep
    russ
    vulkan-loader
  ];
  
  programs.zsh.enable = true;

  system.defaults = {
    dock = {
      autohide = true;
      autohide-delay = 0.0;
    };

    CustomUserPreferences.NSGlobalDomain = {
      NSConvolutionOverride1 = 1.0e-6;
    };
  };

  system.stateVersion = 6;
}
