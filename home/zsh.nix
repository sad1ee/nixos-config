{
  pkgs,
  config,
  ...
}: {
  programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    historySubstringSearch = {
      enable = true;
      searchUpKey = "^p";
      searchDownKey = "^n";
    };

    history.size = 5000;

    shellAliases = {
      cd = "z";
      c = "clear";
      v = "nvim";
      ls = "lsd";
      la = "lsd -A";
      ll = "lsd -lAg";
      lt = "lsd -A -I .git -I .ansible -I .vagrant --tree --depth 3";
      llink = "lsd --tree --depth 3 --blocks links,name";
      cat = "bat --paging=never";
      less = "bat --paging=always";
      diff = "bat --diff --diff-context 4";
      nrs = "sudo nixos-rebuild switch --flake ${config.home.homeDirectory}/repos/github/nixos-config";
      dsta = "docker container start";
      dstp = "docker container stop";
      dstpa = "docker container stop $(docker ps -q)";
      drs = "docker container restart";
      drsa = "docker container restart $(docker ps -q)";
      dls = "docker container ls --format \"table {{.Names}}\t{{.Status}}\t{{.Ports}}\"";
      dlsa = "docker container ls -a --format \"table {{.Names}}\t{{.Status}}\t{{.Ports}}\"";
      dlog = "docker container logs";
      drm = "docker container rm";
      drmf = "docker container rm -f";
      dils = "docker image ls";
      dnls = "docker network ls";
      dvls = "docker volume ls";
      dtop = "docker top";
      dstat = "docker stats --format \"table {{.Name}}\t{{.CPUPerc}}\t{{.MemPerc}} | {{.MemUsage}}\t{{.BlockIO}}\t{{.NetIO}}\"";
    };

    envExtra = ''
      export MANPAGER='nvim +Man!'
      export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/rbw/ssh-agent-socket"
      export LC_ALL="C.UTF-8"
      export LANG="C.UTF-8"
    '';

    initContent = ''
      zstyle ':completion:*' use-cache on
      zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/.zcompcache"
      zstyle ':completion:*' group-name ""
      zstyle ':completion:*:descriptions' format '[%d]'
      zstyle ':completion:*' matcher-list "" 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
      zstyle ':completion:*' list-colors "$\{(s.:.)LS_COLORS}"
      zstyle ':completion:*' menu no
      zstyle ':fzf-tab:*' use-fzf-default-opts yes
      zstyle ':fzf-tab:*' accept-line enter
      zstyle ':fzf-tab:*' continuous-trigger "/"
      zstyle ':fzf-tab:complete:*' fzf-preview 'bat --color=always --style=plain --paging=never --line-range=:500 $realpath 2>/dev/null || lsd -1 --color=always $realpath'
      zstyle ':fzf-tab:complete:cd:*' fzf-preview 'lsd -1 --color=always $realpath'
      zstyle ':fzf-tab:*' fzf-pad 4
      zstyle ':fzf-tab:*' switch-group '<' '>'

      alias -g -- -h='-h 2>&1 | bat --language=help --style=plain --paging=never'
      alias -g -- --help='--help 2>&1 | bat --language=help --style=plain --paging=never'

      function zvm_config() {
        ZVM_VI_HIGHLIGHT_FOREGROUND=white
        ZVM_VI_HIGHLIGHT_BACKGROUND='#eb6f92'
        ZVM_VI_HIGHLIGHT_EXTRASTYLE=bold
      }

      function zvm_after_init() {
        bindkey '^P' history-substring-search-up
        bindkey '^N' history-substring-search-down
        bindkey '^R' fzf-history-widget
      }
    ''; # FIX: double esc doesnt add sudo
    # FIX: zvm highlight color doesnt apply

    setOptions = [
      "appendhistory"
      "sharehistory"
      "hist_ignore_space"
      "hist_ignore_all_dups"
      "hist_save_no_dups"
      "hist_ignore_dups"
      "hist_find_no_dups"
    ];

    plugins = [
      {
        name = "zsh-you-should-use";
        src = pkgs.zsh-you-should-use;
        file = "/share/zsh/plugins/you-should-use/you-should-use.plugin.zsh";
      }
      {
        name = "zsh-fzf-tab";
        src = pkgs.zsh-fzf-tab;
        file = "/share/fzf-tab/fzf-tab.plugin.zsh";
      }
      {
        name = "vi-mode";
        src = pkgs.zsh-vi-mode;
        file = "/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
      }
    ];

    oh-my-zsh = {
      enable = true;
      plugins = [
        "command-not-found"
        "docker" # completions & aliases
        "docker-compose" # completions & aliases
      ];
      theme = "robbyrussell";
    };
  };

  home.packages = with pkgs; [
    zsh-you-should-use
    zsh-fzf-tab
    zsh-vi-mode
  ];
}
