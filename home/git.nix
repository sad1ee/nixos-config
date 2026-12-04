{config, ...}: {
  programs = {
    git = {
      enable = true;

      ignores = [];

      settings = {
        core = {
          editor = "nvim";
          autocrlf = "input";
        };

        init = {
          defaultBranch = "main";
        };

        color = {
          ui = "auto";
          branch = "auto";
          diff = "auto";
          status = "auto";
          interactive = "auto";
        };

        pull = {
          rebase = true;
        };

        commit = {
          verbose = true;
          gpgSign = true;
        };

        push = {
          default = "simple";
        };

        fetch = {
          prune = true;
        };

        gpg = {
          format = "ssh";
        };

        user = {
          name = "sad1ee";
          email = "sad1ee@mailbox.org";
          signingKey = "${config.home.homeDirectory}/.ssh/sad1ee.pub";
        };

        url = {
          "git@github.com:" = {
            insteadOf = "https://github.com/";
          };
        };
      };
    };
  };
}
