{ config, pkgs, inputs, ... }:

{
  imports = [ 
    ./fish.nix
    ./nixvim.nix
    inputs.nixvim.homeModules.nixvim
  ];

  home.stateVersion = "26.11";  # match install; don't bump later

  programs.git = {
    enable = true;
    settings.user = { name = "Alviss Raghnall"; email = "isiomastewart@gmail.com"; };
  };

  programs.fzf.enable = true;            
  programs.direnv = {                    
    enable = true;
    nix-direnv.enable = true;
  };

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;

    opts = {
      number = true;
      relativenumber = true;
      shiftwidth = 2;
      expandtab = true;
    };
  };
 
  home.packages = with pkgs; [
    ripgrep fd jq gh
    rustup go
    gcc gnumake cmake pkg-config binutils
    jdk25
  ];

  home.sessionPath = [ "$HOME/.cargo/bin" "$HOME/go/bin" ];
}
