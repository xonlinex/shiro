{ config, ... }:
{
  programs.fish = {
    enable = true;

    shellAliases = {
      ls = "eza --icons --group-directories-first";
      la = "eza --icons --group-directories-first -a";
      lsa = "eza --icons --group-directories-first -a";
      ll = "eza --icons --group-directories-first -l";
      lla = "eza --icons --group-directories-first -la";
      lt = "eza --icons --group-directories-first -T -L 1";
      lta = "eza --icons --group-directories-first -T -L 1 -a";
      lt2 = "eza --icons --group-directories-first -T -L 2";
      lta2 = "eza --icons --group-directories-first -T -L 2 -a";
      lt3 = "eza --icons --group-directories-first -T -L 3";
      lta3 = "eza --icons --group-directories-first -T -L 3 -a";
      tree = "eza --icons -T";
      cat = "bat";
      z = "zoxide";
      ff = "fastfetch";
      ss = "sesh connect (sesh list | fzf)";
      v = "nvim";
      vi = "nvim";
      vim = "nvim";
    };

    shellAbbrs = {
      hms = "home-manager switch --flake .#${config.home.username}";
      nrs = "sudo nixos-rebuild switch --flake .#kotori";
      dv = "devenv";
      dvnt = "devenv --no-tui";
      c = "clear";
      p = "python";
      g = "git";
      gcl = "git clone";
      gst = "git status";
    };

    functions = {
      auto_venv = {
        onVariable = "PWD";
        body = ''
          if test -f .venv/bin/activate.fish
              source .venv/bin/activate.fish
          else if set -q VIRTUAL_ENV
              deactivate
          end
        '';
      };
    };

    interactiveShellInit = ''
      set fish_greeting ""

      # Enable vim_mode
      fish_vi_key_bindings
      set -g fish_cursor_default block
      set -g fish_cursor_insert line blink
      set -g fish_cursor_replace_one underscore blink
      set -g fish_cursor_visual block
    '';
  };
}
