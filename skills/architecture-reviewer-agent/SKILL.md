---
name: architecture-reviewer-agent
description: "Run the AI-DLC Architecture Reviewer Agent directly: independent review of architecture, domain design, contract, NFR and code-plan artifacts."
argument-hint: "[artifact or stage to review]"
---

Invoke the AI-DLC agent **`aidlc-architecture-reviewer-agent`** directly. Do not route through the conductor or another agent.

1. **Dispatch.** If `run_subagent` is available and a subagent profile `aidlc-plugin:aidlc-architecture-reviewer-agent` is registered (Devin CLI/Desktop), dispatch the user's request to it as the task. In cloud sessions or when the profile is absent, continue inline.
2. **Inline fallback.** Read `<plugin>/agents/aidlc-architecture-reviewer-agent.md` in full and adopt that persona. `<plugin>` = the plugin root, two levels above this file.
3. **Stage context.** This agent is the `reviewer` for stages whose INDEX row names it (`domain-design`, `units-generation`, `contract-design`, `functional-design`, `nfr-requirements`, `nfr-design`). If the user names an artifact or stage, read `aidlc-core/protocols/stage-protocol-reviewer.md` and `stage-protocol-reviewer-unit.md`, review per `reviewer_max_iterations`, and report findings. Otherwise review the architecture/design artifact the user points at.
4. Treat `agents/` and `aidlc-core/` as read-only; write review outputs to the project only.
