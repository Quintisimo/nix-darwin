{
  email,
  macos-gitignore,
  ...
}:
{
  config = {
    xdg.configFile."git/ignore".source = "${macos-gitignore}/Global/macOS.gitignore";
    programs.git = {
      enable = true;
      lfs.enable = true;
      settings = {
        core = {
          pager = "delta";
        };
        user = {
          name = "Quintus Cardozo";
          email = email;
        };
        init = {
          defaultBranch = "main";
        };
        interactive = {
          diffFilter = "delta --color-only";
        };
        delta = {
          navigate = "true";
          side-by-side = true;
        };
        fetch = {
          prune = true;
        };
        status = {
          short = true;
        };
        push = {
          default = "simple";
          autoSetupRemote = true;
        };
        rebase = {
          autoSquash = true;
          autoStash = true;
          updateRefs = true;
        };
        merge = {
          conflictStyle = "zdiff3";
        };
        rerere = {
          enable = true;
          autoupdate = true;
        };
        help = {
          autocorrect = "prompt";
        };
        alias = {
          undo = "reset --soft HEAD~1";
          update = "rebase origin/main";
          force-push = "push --force-with-lease";
          fixup = "!sh -c 'git add . && git commit --fixup=$1 && git rebase --autosquash origin/main'";
          amend = "!sh -c 'git add . && git commit --amend --no-edit'";
          amend-and-push = "!sh -c 'git amend && git force-push'";
        };
      };
    };
  };
}
