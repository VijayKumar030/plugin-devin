---
name: lifecycle
description: "Run the complete 33-stage AI-DLC lifecycle end-to-end (initialization, ideation, inception, construction, operation) with gates, reviewers, sensors and scope filtering."
argument-hint: "[scope-slug] [request]"
---

Run the **complete AI-DLC lifecycle** — all 33 stages in `aidlc-core/stages/INDEX.md` order.

`<plugin>` is the plugin root: the directory two levels above this file (it contains `agents/`, `aidlc-core/`, `skills/`, `rules/`). Treat `agents/` and `aidlc-core/` as read-only; write all outputs to the project, never the plugin.

Follow the conductor's full-workflow procedure (`skills/aidlc/SKILL.md`, Step 4b) exactly:

1. **Initialize.** Run the three initialization stages in order: `workspace-scaffold`, `workspace-detection`, `state-init`.
2. **Scope.** Run `scope-definition`. If the user passed a scope slug (e.g. `aidlc-classic`, `aidlc-mvp`, `aidlc-feature`, `aidlc-bugfix`), use the matching file in `aidlc-core/stages/scopes/`; otherwise default to `aidlc-classic` for the full lifecycle and confirm with the user.
3. **Walk all 33 stages** in INDEX order. For each stage:
   - Skip it **only** when its `scopes:` list excludes the chosen scope or its `condition` does not hold — state the skip in one line. Never skip a stage silently, and never run a stage whose required `requires_stage`/`consumes` prerequisites are missing without first offering to run them.
   - Load the stage file, `aidlc-core/protocols/stage-protocol.md` plus every protocol module it names, the lead agent's `agents/<agent>.md`, `aidlc-core/knowledge/<agent>/` + `knowledge/aidlc-shared/`, `aidlc-core/gates/README.md` and the stage's `sensors:` files.
   - Execute as the stage's `lead_agent`. When `mode: subagent` and a `run_subagent` profile `aidlc-plugin:<agent>` exists (Devin CLI/Desktop), dispatch it; in cloud sessions or when the profile is absent, read the agent file and work inline as that agent.
   - Honour `support_agents`, `reviewer` (up to `reviewer_max_iterations`), and `sensors:` (blocking findings must be fixed or explicitly overridden by the user).
   - **HARD STOP at every approval gate** (`aidlc-core/gates/README.md`, `stage-protocol.md` §1–§2). Never approve on the user's behalf.
4. **Construction loops.** Stages with `for_each: unit-of-work` repeat per unit per `stage-protocol-construction.md` / `stage-protocol-checkpoint.md`.
5. **Phase boundaries.** Run `stage-protocol-governance.md` §13 at each phase transition.
6. **Bookkeeping.** Keep `aidlc/aidlc-state.md` (format: `knowledge/aidlc-shared/state-template.md`) and `aidlc/audit.md` (format: `knowledge/aidlc-shared/audit-format.md`) updated; when the Bun engine under `aidlc-core/tools/` is unavailable, do this bookkeeping manually. Do not edit or execute files in `aidlc-core/tools/` unless the user asks.
7. **Knowledge/context stages.** Include the knowledge and memory stages the INDEX and stage files call for — do not bypass `practices-discovery`, `domain-design`, `nfr-*`, `observability-setup`, or any other stage because it is not code.

Finish by reporting: artifacts produced (paths), every gate outcome, stages skipped and why, and the final state of the lifecycle.
