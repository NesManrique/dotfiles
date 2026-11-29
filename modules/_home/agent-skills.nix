{
  inputs,
  lib,
  ...
}: let
  # Paths are for the pinned snapshot; skill names/layout may change on upgrade.
  mattSkills = {
    code-review = "engineering/code-review";
    codebase-design = "engineering/codebase-design";
    diagnosing-bugs = "engineering/diagnosing-bugs";
    domain-modeling = "engineering/domain-modeling";
    grill-me = "productivity/grill-me";
    grill-with-docs = "engineering/grill-with-docs";
    grilling = "productivity/grilling";
    handoff = "productivity/handoff";
    implement = "engineering/implement";
    improve-codebase-architecture = "engineering/improve-codebase-architecture";
    pr = "engineering/pr";
    prototype = "engineering/prototype";
    research = "engineering/research";
    setup-matt-pocock-skills = "engineering/setup-matt-pocock-skills";
    tdd = "engineering/tdd";
    teach = "productivity/teach";
    to-spec = "engineering/to-spec";
    to-tickets = "engineering/to-tickets";
    triage = "engineering/triage";
    wizard = "engineering/wizard";
    writing-for-agents = "productivity/writing-for-agents";
  };
  alliumSkills = ["allium" "distill" "elicit" "propagate" "tend" "weed" "witness"];
  ponytailSkills = ["ponytail" "ponytail-audit" "ponytail-debt" "ponytail-review"];
  pstackSkills = ["blast-radius" "how" "technical-writing" "unslop" "why"];
  localSkills = ["commit-message" "golang-patterns" "golang-testing"];
in {
  # Own individual folders so agents can install other names as writable trials.
  home.file =
    lib.mapAttrs' (
      name: path:
        lib.nameValuePair ".agents/skills/${name}" {
          source = "${inputs.matt-skills}/skills/${path}";
        }
    )
    mattSkills
    // lib.genAttrs (map (name: ".agents/skills/${name}") alliumSkills) (target: {
      source = "${inputs.allium-skills}/skills/${builtins.baseNameOf target}";
    })
    // lib.genAttrs (map (name: ".agents/skills/${name}") ponytailSkills) (target: {
      source = "${inputs.ponytail-skills}/skills/${builtins.baseNameOf target}";
    })
    // lib.genAttrs (map (name: ".agents/skills/${name}") pstackSkills) (target: {
      source = "${inputs.pstack-skills}/pstack/skills/${builtins.baseNameOf target}";
    })
    // lib.genAttrs (map (name: ".agents/skills/${name}") localSkills) (target: {
      source = ../../config-files/agent-skills + "/${builtins.baseNameOf target}";
    })
    // {
      ".codex/AGENTS.md".source = ../../config-files/codex/AGENTS.md;
    };
}
