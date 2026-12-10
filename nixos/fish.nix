
{ config, pkgs, ... }:

{
  programs.fish = {
    enable = true;

    shellAliases = {
	# NixOS
	rebuild = "sudo nixos-rebuild switch --flake ~/config#nixos";
	rebuild-test = "sudo nixos-rebuild test --flake ~/config#nixos";
	update = "nix flake update --flake ~/config";
    };

    shellAbbrs = {
      # Git
      g = "git";
      gst = "git status";
      gss = "git status -sb";
      ga = "git add";
      gaa = "git add --all";
      gc = "git commit";
      gcm = "git commit -m";
      gca = "git commit --amend";
      gd = "git diff";
      gds = "git diff --staged";
      gl = "git log --oneline --graph --decorate";
      gp = "git push";
      gpl = "git pull";
      gpf = "git push --force-with-lease";
      gco = "git checkout";
      gsw = "git switch";
      gcb = "git switch -c";
      gb = "git branch";
      gbd = "git branch -d";
      gcl = "git clone";

      # Cargo
      c = "cargo";
      cb = "cargo build";
      cr = "cargo run";
      ct = "cargo test";
      cc = "cargo check";

      # Go
      gor = "go run";
      gob = "go build";
      got = "go test";

      # Navigation
      ".." = "cd ..";
      "..." = "cd ../..";

      # Utilities
      ll = "ls -lah";
      la = "ls -A";
      grep = "rg";
    };
  };
}

