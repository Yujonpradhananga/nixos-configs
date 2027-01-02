{config, pkgs, inputs, ...}:
{
  imports = [
   ./mango
  ];
  home.username = "yujon";
  home.homeDirectory = "/home/yujon";
  home.stateVersion = "25.11";
  home.packages = [
    (pkgs.callPackage ./pkgs/river-pilot.nix { })
  ];
  home.sessionVariables = {
    EDITOR = "nvim"; 
    QML2_IMPORT_PATH="$HOME/.local/lib/qt6/qml";
    XCURSOR_THEME = "Bocchi-The-Cursor";
    XCURSOR_SIZE = "24";
  };
home.file.".local/share/fonts/".source = ./Fonts;
 systemd.user.sessionVariables = {
   XDG_CURRENT_DESKTOP = "wlroots";
 };
fonts.fontconfig = {
  enable = true;
  defaultFonts = {
    monospace = [ "MonoLisa" ];
    sansSerif = [ "Noto Sans" ];
  };
};
  home.pointerCursor = {
    package = pkgs.callPackage ./pkgs/bocchiCursor.nix {};
    name = "Bocchi-The-Cursor";
    size = 24;
    gtk.enable = true;
  };
  programs.zsh = {
      enable = true;
      sessionVariables = {
      EDITOR = "nvim";
      };   
      oh-my-zsh = {
        enable = true;
        theme = "robbyrussell";
        plugins = [ "git" "sudo" ];
      };
    
    plugins = [
      {
        name = "zsh-autosuggestions";
        src = pkgs.zsh-autosuggestions;
        file = "share/zsh-autosuggestions/zsh-autosuggestions.zsh";
      }
      {
        name = "zsh-syntax-highlighting";
        src = pkgs.zsh-syntax-highlighting;
        file = "share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh";
      }
      {
        name = "zsh-vi-mode";
        src = pkgs.zsh-vi-mode;
        file = "share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
      }
    ];

initContent = ''
  export EDITOR=nvim
  bindkey '^W' backward-kill-word
  function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    command yazi "''$@" --cwd-file="''$tmp"
    IFS= read -r -d $'\0' cwd < "''$tmp"
    [ "''$cwd" != "''$PWD" ] && [ -d "''$cwd" ] && builtin cd -- "''$cwd"
    rm -f -- "''$tmp"
  }
'';
profileExtra = ''
          if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
              exec start-hyprland
          fi
        '';
  };
}
