self:
{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib)
    getExe
    mapAttrs
    ;

  packages = mapAttrs (pname: package: self.lib.maybeCachePackage self package) {
    inherit (pkgs)
      fzf
      hck
      ripgrep
      ;
  };

  cfg = config.hm-gep.programs.git;

  fn = command: "!_() { git ${command}; }; _";
in
with packages;
{
  hm-gep.programs.git = {
    enable = true;
    package = self.lib.maybeCachePackage self pkgs.git;
    settings = {
      alias = {
        c = "commit --reset-author --reedit-message HEAD";
        cn = "commit";
        ca = "commit --amend";
        can = "commit --amend --no-edit";
        cs = "commit --all";
        chp = "cherry-pick";
        chpa = "cherry-pick --abort";
        m = "merge";
        ma = "merge --abort";
        ri = "rebase -i";
        rc = "rebase --continue";
        ra = "rebase --abort";
        st = "stash --include-untracked";
        sp = "stash pop";
        sd = "stash drop";
        sl = "stash list";
        ss = fn "stash show \${1:-0} -p --include-untracked \"\${@:2}\"";
        s = "status";
        b = "branch --format='%(HEAD) %(color:yellow)%(refname:short)%(color:reset) - %(contents:subject) %(color:green)(%(committerdate:relative)) [%(authorname)]'";
        bir = "bisect reset HEAD";
        big = "bisect good";
        bib = "bisect bad";
        biv = "bisect view --oneline";
        bil = "bisect log";
        d = "diff";
        dw = "diff --word-diff";
        ds = "diff --staged";
        sw = fn "switch $(git branch | ${getExe hck} -f2 | ${getExe fzf})";
        co = "checkout";
        cob = "checkout -b";
        f = "fetch";
        cl = "clone --recursive";
        gh = fn "cl git@github.com:$1 \${@:2}";
        pl = "pull";
        ps = "push";
        psf = "push --force-with-lease";
        l = "log --pretty=format:'%C(magenta)%h%Creset -%C(red)%d%Creset %s %C(dim green)(%cr) [%an]' --abbrev-commit";
        lm = "l --author='${cfg.settings.user.name}'";
        lg = fn "log --oneline | ${getExe ripgrep} \"$*\"";
      };
      user = {
        name = "Gutyina Gergő";
        email = "gutyina.gergo.2@gmail.com";
        signingKey = "~/.ssh/id_ed25519.pub";
      };
      advice.detachedHead = false;
      init.defaultBranch = "main";
      safe.directory = "*";
      core.editor = "nvim";
      core.untrackedcache = true;
      core.fsmonitor = true;
      gpg.format = "ssh";
      commit.gpgSign = true;
      push.autoSetupRemote = true;
      pull.rebase = true;
      rerere.enabled = true;
      branch.sort = "-committerdate";
    };
  };

  hm-gep.home.packages =
    with pkgs;
    self.lib.maybeCachePackages self [
      git-extras
    ];
}
