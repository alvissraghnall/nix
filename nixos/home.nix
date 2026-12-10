{ config, pkgs, ... }:

{
  imports = [ ./fish.nix ];

  home.stateVersion = "26.11";  # match install; don't bump later

  programs.git = {
    enable = true;
    settings.user = { name = "Alviss Raghnall"; email = "isiomastewart@gmail.com"; };
  };

  programs.neovim = { enable = true; defaultEditor = true; };
  programs.fzf.enable = true;            
  programs.direnv = {                    
    enable = true;
    nix-direnv.enable = true;
  };

  home.packages = with pkgs; [
    ripgrep fd jq gh
    rustup go
    gcc gnumake cmake pkg-config binutils
    jdk25
  ];

  home.sessionPath = [ "$HOME/.cargo/bin" "$HOME/go/bin" ];
}
