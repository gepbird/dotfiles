self:
{
  pkgs,
  ...
}:

{
  hm-gep.programs.delta = {
    enable = true;
    package = self.lib.maybeCachePackage self pkgs.delta;
    enableGitIntegration = true;
    options = {
      hunk-header-decoration-style = "ul";
    };
  };

  nixpkgs.overlays = [
    (final: prev: {
      delta = prev.delta.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
          # TODO: remove when fix is released: https://github.com/dandavison/delta/issues/2316
          (prev.fetchpatch2 {
            name = "fix-crash-with-weird-utf-8-characters.patch";
            url = "https://github.com/dandavison/delta/commit/3afadb35e1dac21186f926e1d4fb29136a3e1c9c.diff?full_index=1";
            hash = "sha256-neMkulUkXG0n9qHVaDSjzRoiOOoGmegHYoNI0WNRGmQ=";
          })
        ];
      });
    })
  ];
}
