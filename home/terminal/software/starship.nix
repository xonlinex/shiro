{ pkgs, ... }:

{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    enableZshIntegration = true;

    settings = {
      add_newline = true;

      format = ''
        $status$hostname[:: ](bold yellow)$directory$git_branch$git_status$python$nix_shell$cmd_duration
        $character'';

      status = {
        disabled = false;
        format = "[$symbol ]($style)";
        symbol = "┃";
        success_symbol = "[┃](bold yellow)";
        style = "bold red";
        map_symbol = false;
      };

      hostname = {
        format = "[$hostname]($style) ";
        style = "bold white";
        ssh_only = false;
      };

      directory = {
        format = "[󰝰 $path]($style) ";
        style = "bold green";
        truncation_length = 1;
        truncation_symbol = "";
        home_symbol = "~";
      };

      character = {
        success_symbol = "[┃](bold yellow) [»](bold green)";
        error_symbol = "[┃](bold red) [»](bold red)";
        vicmd_symbol = "[┃](bold yellow) [V](bold green)";
        vimcmd_replace_one_symbol = "[┃](bold yellow) [R](bold red)";
        vimcmd_visual_symbol = "[┃](bold yellow) [V](bold yellow)";
      };

      git_branch = {
        format = "[$symbol$branch]($style) ";
        style = "cyan";
        symbol = " ";
      };

      git_status = {
        format = "([\\[$all_status$ahead_behind\\]]($style) )";
        style = "red";
        conflicted = "=";
        ahead = "↑";
        behind = "↓";
        diverged = "↕";
        up_to_date = "";
        untracked = "?";
        stashed = "";
        modified = "!";
        staged = "+";
        renamed = "»";
        deleted = "x";
      };

      python = {
        symbol = " ";
        format = "[($symbol\\($virtualenv\\) )]($style)";
        style = "bold yellow";
      };

      cmd_duration = {
        format = "[ $duration]($style) ";
        style = "yellow";
        min_time = 2000;
        show_milliseconds = true;
      };

      nix_shell = {
        disabled = false;
        symbol = "  ";
        format = "[$symbol $name]($style) ";
        style = "bold blue";
        heuristic = false;
      };

      jobs.disabled = true;
    };
  };
}
