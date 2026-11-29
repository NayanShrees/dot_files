{ ... }:

{
  programs.tmux = {
    enable = true;
    mouse = true;
    baseIndex = 1;
    keyMode = "vi";
    terminal = "tmux-256colour";
    extraConfig = ''
      set -as terminal-features ",alacritty*:RGB"
      setw -g pane-base-index 1
      set -g renumber-windows on

      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      bind c new-window -c "#{pane_current_path}"

      unbind '"'
      unbind '%'
    '';
  };
}
