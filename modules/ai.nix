self:
{
  config,
  lib,
  pkgs,
  ...
}:

{
  sops.secrets = {
    "gep/ai-api-keys/lumo".owner = config.users.users.gep.name;
    "gep/ai-api-keys/openrouter".owner = config.users.users.gep.name;
    "gep/ai-api-keys/uni-obuda".owner = config.users.users.gep.name;
  };

  hm-gep.home.sessionVariables = lib.optionalAttrs config.enableSecrets {
    LUMO_API_KEY = "$(cat ${config.secrets.gep.ai-api-keys.lumo})";
    OPENROUTER_API_KEY = "$(cat ${config.secrets.gep.ai-api-keys.openrouter})";
    UNI_OBUDA_API_KEY = "$(cat ${config.secrets.gep.ai-api-keys.uni-obuda})";
  };

  hm-gep.home.packages =
    with pkgs;
    self.lib.maybeCachePackages self [
      claude-code
      pi-coding-agent
      proton-lumo-code
      qwen-code
    ];
}
