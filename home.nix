 { config, pkgs, lib, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "naidneelttil";
  home.homeDirectory = "/home/naidneelttil";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "23.11"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  #allow unfree
  nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    hello
    pciutils
    nethack
    gh
    fastfetch
    fd
    btop
    gtop
    gping
    hyperfine
    duf
    emacs
    hyfetch
    tldr   
    gcc
    mpich
    claude-code
  #  libcanberra-gtk3
 #   gtk4
#    ciscoPacketTracer8
    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. If you don't want to manage your shell through Home
  # Manager then you have to manually source 'hm-session-vars.sh' located at
  # either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/naidneelttil/etc/profile.d/hm-session-vars.sh
  #
  programs.git = {
    enable = true;
    settings.user.name = "naidneelttil";
    settings.user.email = "naidneelttil@protonmail.com";

  };

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  programs.neovim = {
    enable = true;
    withRuby = false;
    withPython3 = false;
    plugins = [
      pkgs.vimPlugins.kanagawa-nvim
      (pkgs.vimUtils.buildVimPlugin {
        name = "odin-vim";
        src = pkgs.fetchFromGitHub {
          owner = "tetralux";
          repo = "odin.vim";
          rev = "master";
          sha256 = "sha256-dfSSaKthDUBg5vvs62yxBgq/kHzOn4myi+jbiS+9PnY=";
        };
      })
    ];
    extraLuaConfig = ''
      vim.cmd.colorscheme("kanagawa")
      vim.opt.number = true
    '';
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;



}
