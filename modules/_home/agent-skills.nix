{
  inputs,
  lib,
  ...
}: let
  # Paths are for the pinned snapshot; skill names/layout may change on upgrade.
  mattSkills = {
    design-an-interface = "deprecated/design-an-interface";
    diagnose = "engineering/diagnose";
    grill-me = "productivity/grill-me";
    grill-with-docs = "engineering/grill-with-docs";
    handoff = "productivity/handoff";
    improve-codebase-architecture = "engineering/improve-codebase-architecture";
    prototype = "engineering/prototype";
    review = "in-progress/review";
    setup-matt-pocock-skills = "engineering/setup-matt-pocock-skills";
    tdd = "engineering/tdd";
    teach = "in-progress/teach";
    to-issues = "engineering/to-issues";
    to-prd = "engineering/to-prd";
    triage = "engineering/triage";
    write-a-skill = "productivity/write-a-skill";
    zoom-out = "engineering/zoom-out";
  };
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
    // lib.genAttrs (map (name: ".agents/skills/${name}") localSkills) (target: {
      source = ../../config-files/agent-skills + "/${builtins.baseNameOf target}";
    })
    // {
      ".agents/skills/ponytail".source = "${inputs.ponytail-skills}/skills/ponytail";
      ".codex/AGENTS.md".source = ../../config-files/codex/AGENTS.md;
    };
}
