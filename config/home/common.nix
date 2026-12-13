{ pkgs }:
{
  news.display = "silent";
  xdg.configFile = {
    "nix/nix.conf".text = "experimental-features = nix-command flakes";
    "rex/init.lua".source = ../rex/init.lua;
    "ghostty/config".text = ''
      font-family = SF Mono Nerd
      font-size = 14
      theme = Gruvbox Dark Hard
      command = ${pkgs.fish}/bin/fish -c "${pkgs.tmux}/bin/tmux attach; or ${pkgs.tmux}/bin/tmux"
    '';
  };
  fonts.fontconfig.enable = true;
}
