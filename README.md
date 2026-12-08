# plugin-devin — AI-DLC plugin for Devin

Production-ready Devin plugin that integrates the full AI-DLC (AI-Driven
Development Life Cycle) workflow into Devin chat. All 14 AI-DLC agents and the
shared workflow assets are copied **unchanged** from
[VijayKumar030/aidlc-workflows](https://github.com/VijayKumar030/aidlc-workflows);
this repo only adds the plugin manifest and thin per-agent/per-lifecycle skills.

## Install

```bash
devin plugins install VijayKumar030/plugin-devin
```

Plugin skills are namespaced: `/<plugin>:<skill>`, so commands below are
invoked as `/aidlc-plugin:<skill>`.

## Commands

### Full lifecycle

- `/aidlc-plugin:lifecycle [scope-slug] [request]` — runs the **complete
  33-stage AI-DLC lifecycle** end-to-end (initialization → ideation → inception
  → construction → operation), honouring scope filtering, `condition`s,
  `requires_stage` prerequisites, per-unit construction loops, reviewers,
  sensors, and stopping at every approval gate.
- `/aidlc-plugin:aidlc` — the conductor skill. With no arguments it runs the
  same full workflow; `/aidlc-plugin:aidlc <stage-slug>` runs one stage;
  `/aidlc-plugin:aidlc <agent-name>` runs one agent.

### Per-agent commands (no rerouting)

Each command invokes exactly one AI-DLC agent — the same agent the conductor
would pick for that intent — without redirecting through another agent:

| Command | Agent | Typical stages |
| --- | --- | --- |
| `/aidlc-plugin:product-agent` | aidlc-product-agent | intent-capture, market-research, scope-definition, requirements-analysis, user-stories |
| `/aidlc-plugin:product-lead-agent` | aidlc-product-lead-agent | reviewer of requirements/stories/UX |
| `/aidlc-plugin:design-agent` | aidlc-design-agent | rough-mockups, refined-mockups |
| `/aidlc-plugin:architect-agent` | aidlc-architect-agent | feasibility, domain-design, units-generation, contract-design, functional-design, nfr-requirements, nfr-design |
| `/aidlc-plugin:architecture-reviewer-agent` | aidlc-architecture-reviewer-agent | architecture/design reviewer |
| `/aidlc-plugin:aws-platform-agent` | aidlc-aws-platform-agent | infrastructure-design, environment-provisioning |
| `/aidlc-plugin:developer-agent` | aidlc-developer-agent | reverse-engineering, code-generation |
| `/aidlc-plugin:quality-agent` | aidlc-quality-agent | build-and-test, performance-validation |
| `/aidlc-plugin:devsecops-agent` | aidlc-devsecops-agent | security support across NFR/infra/build/env |
| `/aidlc-plugin:pipeline-deploy-agent` | aidlc-pipeline-deploy-agent | practices-discovery, ci-pipeline, deployment-pipeline, deployment-execution |
| `/aidlc-plugin:operations-agent` | aidlc-operations-agent | observability-setup, incident-response, feedback-optimization |
| `/aidlc-plugin:compliance-agent` | aidlc-compliance-agent | regulatory/privacy support |
| `/aidlc-plugin:delivery-agent` | aidlc-delivery-agent | team-formation, delivery-planning, approval-handoff |
| `/aidlc-plugin:composer-agent` | aidlc-composer-agent | workflow composition / stage selection |

### Intent-based invocation

Any other SDLC request ("add OAuth login", "design the schema", "set up CI")
is classified by `rules/aidlc-routing.md` and routed to exactly one stage and
one agent — no silent rerouting. Stage `lead_agent` in
`aidlc-core/stages/INDEX.md` always wins over intent matching.

## How the workflow goes

The AI-DLC lifecycle is a gated pipeline of **33 stages** across five phases,
defined in `aidlc-core/stages/INDEX.md`. Every stage has a `lead_agent`,
optional `support_agents`, a `reviewer`, `sensors`, `requires_stage`
prerequisites, `consumes`/`produces` artifacts, and an approval gate. A stage
never starts before its prerequisites are done, and the run **hard-stops at
every gate** until you approve.

```
request
  │
  ├─ explicit command? ──► /aidlc-plugin:<agent>      (one agent, no reroute)
  ├─ /aidlc-plugin:lifecycle ──► all 33 stages, scope-filtered
  └─ plain SDLC request ──► aidlc conductor ──► routing rule ──► 1 stage + 1 agent
```

### Phase 1 — Initialization (stages 1–3, always run)

`workspace-scaffold` → `workspace-detection` → `state-init`. Detects or creates
the `aidlc/` workspace in your project and initializes state + audit files.

### Phase 2 — Ideation (stages 4–10)

`intent-capture` (product agent; architect + product-lead support) →
`market-research` (conditional) → `feasibility` (architect; AWS + compliance
support) → `scope-definition` (**always** — picks the scope:
`aidlc-classic`/`mvp`/`feature`/`bugfix`/…) → `team-formation` (conditional) →
`rough-mockups` (design) → `approval-handoff` (delivery). **Gate: initiative
approval** before inception begins.

### Phase 3 — Inception (stages 11–19)

`reverse-engineering` (conditional, brownfield) → `practices-discovery`
(pipeline-deploy lead, subagent mode) → `requirements-analysis` (product,
product-lead review) → `user-stories` (mob ensemble: product + design +
developer + quality) → `refined-mockups` → `domain-design` (architect,
architecture-reviewer) → `units-generation` (architect, reviewer) →
`contract-design` (architect + AWS) → `delivery-planning` (delivery).
Each stage loads its protocols, knowledge docs, gate sensors, produces its
artifacts, and stops at its gate.

### Phase 4 — Construction (stages 20–26, per unit-of-work)

For each unit: `functional-design` → `nfr-requirements` → `nfr-design` →
`infrastructure-design` (AWS lead) → `code-generation` (developer, subagent
mode) → `build-and-test` (quality) → `ci-pipeline` (conditional). Engineers,
DevSecOps, compliance and quality sensors run throughout; the
architecture-reviewer reviews design stages. Construction uses
checkpoints and waves per `stage-protocol-construction.md`.

### Phase 5 — Operation (stages 27–33, conditional)

`deployment-pipeline` → `environment-provisioning` (AWS) →
`deployment-execution` → `observability-setup` (operations) →
`incident-response` → `performance-validation` (quality) →
`feedback-optimization` (operations). Feedback loops can send work back to
earlier stages via `stage-protocol-loopback.md`.

### Cross-cutting rules that always apply

- **Scope filtering** — a stage whose `scopes:` list excludes your scope, or
  whose `condition:` doesn't hold, is skipped *with a one-line notice* —
  never silently.
- **Reviewers** — where `reviewer:` is set (e.g. product-lead on requirements,
  architecture-reviewer on design), the artifact is reviewed up to
  `reviewer_max_iterations` before the gate.
- **Sensors** — claim-sources, required-sections, upstream-coverage, linter,
  type-check and traceability sensors check outputs; blocking findings must be
  fixed or explicitly overridden by you.
- **Bookkeeping** — `aidlc/aidlc-state.md` tracks stage status;
  `aidlc/audit.md` logs every gate decision.
- **Knowledge/memory** — agents read `aidlc-core/knowledge/<agent>/` and
  `knowledge/aidlc-shared/` plus `knowledge/memory/` phase notes so context
  carries across sessions and stages.

## Environment compatibility

- **Devin CLI / Desktop (local):** the 14 `agents/*.md` profiles load as
  custom subagents (`aidlc-plugin:<agent>`). Per-agent skills dispatch to those
  profiles when available.
- **Cloud sessions:** plugin subagents do not load there. Every per-agent
  skill falls back to reading `agents/<agent>.md` and working inline as that
  agent, so behaviour is identical minus the separate context window.
- **Engine tools:** `aidlc-core/tools/` (Bun) is optional. When absent, state
  (`aidlc/aidlc-state.md`) and audit (`aidlc/audit.md`) bookkeeping is done
  manually per `skills/aidlc/SKILL.md`.

## Layout

```
plugin-devin/
├── .devin-plugin/plugin.json   # manifest: skills → ./skills, agents → ./agents
├── AGENTS.md                   # always-on workflow rules
├── rules/aidlc-routing.md      # stage/intent → agent routing
├── agents/                     # 14 AI-DLC agents (unchanged)
├── aidlc-core/                 # stages (33 + INDEX), protocols, gates/sensors,
│                               # knowledge, memory, templates, tools
├── skills/
│   ├── aidlc/SKILL.md          # conductor: routing + stage execution
│   ├── lifecycle/SKILL.md      # full 33-stage lifecycle command
│   └── <agent>-agent/          # 14 explicit per-agent commands
└── scripts/                    # sync-aidlc.sh, build-index.py
```

## Updating from AI-DLC

```bash
scripts/sync-aidlc.sh ../aidlc-workflows
```

Re-copies agents and shared assets and regenerates `aidlc-core/stages/INDEX.md`.
A new upstream agent is picked up automatically; add a row to
`rules/aidlc-routing.md` and a skill under `skills/` only to give it explicit
intent signals and a slash command.

## License

AI-DLC content under `agents/` and `aidlc-core/` is MIT No Attribution
(`aidlc-core/LICENSE`). Plugin packaging is MIT-0.
