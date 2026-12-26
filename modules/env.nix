{ config, pkgs, inputs, ... }:
{
  environment.sessionVariables = rec {
    XDG_CACHE_HOME        = "$HOME/.cache";
    XDG_CONFIG_HOME       = "$HOME/.config";
    XDG_DATA_HOME         = "$HOME/.local/share";
    XDG_STATE_HOME        = "$HOME/.local/state";
    XCOMPOSECACHE         = "$XDG_CACHE_HOME/X11/xcompose";
    CARGO_HOME            = "$XDG_DATA_HOME/cargo";
    RUSTUP_HOME           = "$XDG_DATA_HOME/rustup";
    GTK2_RC_FILES         = "$XDG_CONFIG_HOME/gtk-2.0/gtkrc";
    HISTFILE              = "$XDG_STATE_HOME/bash/history";
    ANDROID_USER_HOME     = "$XDG_DATA_HOME/android";
    ANDROID_HOME          = "$XDG_DATA_HOME/android/sdk";
    XDG_BIN_HOME          = "$HOME/.local/bin";
    GNUPGHOME             = "$XDG_DATA_HOME/gnupg";
    WINEPREFIX            = "$XDG_DATA_HOME/wineprefixes/default";
    GOPATH                = "$XDG_DATA_HOME/go";
    GOMODCACHE            = "$XDG_CACHE_HOME/go/mod";
    WGETRC                = "$XDG_CONFIG_HOME/wgetrc";
    NPM_CONFIG_USERCONFIG ="$XDG_CONFIG_HOME/npm/npmrc";
    BUN_INSTALL           = "$XDG_DATA_HOME/bun";
    ZDOTDIR               = "$HOME/.config/zsh";
    GRADLE_USER_HOME      = "$XDG_DATA_HOME/gradle";
    DOCKER_CONFIG         = "$XDG_CONFIG_HOME/docker";
    PATH = [ 
      "${XDG_BIN_HOME}"
      "/opt/soar/bin"
    ];
  };
  environment.variables = {
    ROC_ENABLE_PRE_VEGA = "1";
  };
}
