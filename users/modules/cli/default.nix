{ pkgs, config, inputs,... }:
{
  imports = [
    ./starship.nix
    ./neovim.nix
    ./nix.nix
    ./zsh.nix
  ];

  catppuccin = {
    gitui.enable = true;
    starship.enable = true;
    yazi.enable = true;
    zellij.enable = true;
  };

  programs = {
    git = {
      enable = true;
      settings = {
        user.email = "troy@troywiegand.com";
        user.name = "Troy Wiegand";
        pull.rebase = false;
        init.defaultBranch = "main";
        core.editor = "nvim";
      };
    };

    dircolors.enable = true;

    direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
      silent = true;
    };

    zoxide = {
      enable = true;
      enableBashIntegration = true;
    };

    zellij = {
      enable = true;
      # this enables zellij on shell startup
      #enableBashIntegration = true;
      settings = {
       theme = "catppuccin-mocha";
      };
    };

    atuin = {
      enable = true;
      enableBashIntegration = true;
    };

    gitui = {
      enable = true;
    };

    htop = {
      enable = true;
      # htop overwrites the file all the time, causing home manager
      # to write backups all the time
      #settings = {
      #  hide_kernel_threads = true;
      #  hide_userland_threads = true;
      #  show_program_path = false;
      #};
    };

    yazi = {
      enable = true;
    };
  };

  home.packages = with pkgs; [

    inputs.worktrunk.packages.x86_64-linux.default
    isd
    just
    tdf
    typst
    gh

    # compression
    ouch # all-in-one compression utility
    unzip

    # file system
    gdu # tui to explore directory sizes
    tree
    ueberzugpp # for yazi terminal image previews
    fd

    # RIIR
    ripgrep
    bat
    lsd
    
    # encryption
    age
    sops

    # disks
    ncdu
    dust

    tealdeer
    fzf
    jq # traverse json
    pandoc # document conversion
    watchexec
    yt-dlp
    fastfetch
    trash-cli
    wget
    cmus
    python3
  ];
}
