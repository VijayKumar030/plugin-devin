---
name: operations-agent
description: "Run the AI-DLC Operations Agent directly: observability, SLO/SLI, incident response and feedback-driven optimization."
argument-hint: "[request or stage-slug]"
---

Invoke the AI-DLC agent **`aidlc-operations-agent`** directly. Do not route through the conductor or another agent.

1. **Dispatch.** If `run_subagent` is available and a subagent profile `aidlc-plugin:aidlc-operations-agent` is registered (Devin CLI/Desktop), dispatch the user's request to it as the task. In cloud sessions or when the profile is absent, continue inline.
2. **Inline fallback.** Read `<plugin>/agents/aidlc-operations-agent.md` in full and adopt that persona. `<plugin>` = the plugin root, two levels above this file.
3. **Stage context.** Read `rules/aidlc-routing.md` and `aidlc-core/stages/INDEX.md`. If the request maps to a stage this agent leads — `observability-setup`, `incident-response`, `feedback-optimization` — load that stage file plus `aidlc-core/protocols/stage-protocol.md` and named modules, then run per `skills/aidlc/SKILL.md` (preconditions, reviewer, sensors, HARD STOP at the approval gate). If unstaged, do the agent's scoped work and report artifacts.
4. Treat `agents/` and `aidlc-core/` as read-only; write outputs to the project only.
