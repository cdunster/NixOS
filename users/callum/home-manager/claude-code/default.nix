{ lib, ... }: {
  config = {
    programs.claude-code = {
      enable = lib.mkDefault true;
      context = ./claude-global.md;
      settings = {
        theme = "auto";
        model = "opusplan";
        outputStyle = "Concise";
        attribution = {
          commit = "";
          pr = "";
        };
        spinnerVerbs = {
          mode = "replace";
          verbs = [
            "Calculating"
            "Computing"
          ];
        };
        permissions = {
          allow = [
            "Bash(tree:*)"
            "Bash(find:*)"
            "Bash(grep:*)"
            "Bash(cargo build:*)"
            "Bash(cargo fmt:*)"
            "Bash(cargo test:*)"
            "Bash(cargo clippy:*)"
            "Bash(cargo check:*)"
            "Bash(cargo doc:*)"
            "Bash(gh pr view:*)"
            "Bash(gh pr diff:*)"
            "Bash(gh issue view:*)"
          ];
          deny = [
            "Bash(git push:*)"
            "Bash(gh pr create:*)"
            "Bash(gh pr comment:*)"
            "Bash(gh pr merge:*)"
            "Bash(gh pr edit:*)"
            "Bash(gh issue create:*)"
            "Bash(gh issue comment:*)"
            "Bash(gh issue edit:*)"
            "Bash(kill:*)"
            "Bash(pkill:*)"
            "Bash(killall:*)"
          ];
        };
        awaySummaryEnabled = false;
        feedbackDrafts = "off";
        preferredNotifChannel = "notifications_disabled";
      };
    };
  };
}
