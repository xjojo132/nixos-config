{...}: {
  programs.git = {
    enable = true;
    settings.user.name = "Xander Remmelink";
    settings.user.email = "xj.remmelink@gmail.com";

    settings = {
      init.defaultBranch = "main";
      push.autoSetupRemote = true;
      core.editor = "hx";
      stash.showIncludeUntracked = true;
      # Rebasing the top of a PR stack also moves the branches in between.
      rebase.updateRefs = true;
    };

    # Your aliases
    settings.alias = {
      st = "status";
      lg = "log --oneline --graph --decorate";
      undo = "reset HEAD~1 --mixed";
    };

    ignores = [
      ".DS_Store"
      "node_modules"
      ".env"
      ".env.local"
      "**/.claude/settings.local.json"
    ];
  };

  # Delta for nicer diffs (optional but great)
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      navigate = true;
      side-by-side = true;
      line-numbers = true;
    };
  };
}
