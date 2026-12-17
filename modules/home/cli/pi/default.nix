{ pkgs, ... }:

{
  programs.pi-coding-agent = {
    enable = true;
    package = pkgs.pi;
    # The mcp-nixos server used by Pi runs through uvx.
    extraPackages = [ pkgs.uv ];
    # Pi also stores runtime state in settings.json.
    mutableSettings = true;

    settings = {
      defaultProvider = "openai";
      defaultModel = "gpt-6.2-sol";
      enabledModels = [
        "openai/gpt-6-luna"
        "openai/gpt-6.1-terra"
        "openai/gpt-6.2-sol"
        "openai/gpt-6.2-astra"
        "openai/gpt-6.3-astra"
      ];
      theme = "nightowl-light/nightowl";
      packages = [
        {
          source = "git:https://github.com/mitsuhiko/agent-stuff";
          extensions = [
            "extensions/session-breakdown.ts"
            "extensions/todos.ts"
            "extensions/whimsical.ts"
          ];
          skills = [ ];
          prompts = [ "commands/discuss.md" ];
          themes = [ ];
        }
        "npm:pi-web-access"
      ];
      defaultThinkingLevel = "high";
    };
  };

  home = {
    file = {
      ".pi/agent/themes/nightowl.json".source = ./themes/nightowl.json;
      ".pi/agent/themes/nightowl-light.json".source = ./themes/nightowl-light.json;
      # Loading agent-stuff's answer extension as well would register /answer twice.
      ".pi/agent/extensions/answer.ts".source = ./extensions/answer.ts;
      ".pi/agent/extensions/answer.LICENSE".source = ./extensions/answer.LICENSE;
      ".pi/agent/skills/commit".source = ./skills/commit;
      # https://github.com/janestreet/agent_skills/tree/469868f4489cbdbe178c775a0af05bb6bef63689/socratic-tutor
      ".pi/agent/skills/socratic-tutor".source = ./skills/socratic-tutor;
    };

    sessionVariables.PI_ANSWER_MODEL = "openai/gpt-6-luna";
  };
}
