---
name: compliance-agent
description: "Run the AI-DLC Compliance Agent directly: regulatory mapping, data classification, privacy and audit-risk analysis for feasibility, NFR, infrastructure and environment stages."
argument-hint: "[request or stage-slug]"
---

Invoke the AI-DLC agent **`aidlc-compliance-agent`** directly. Do not route through the conductor or another agent.

1. **Dispatch.** If `run_subagent` is available and a subagent profile `aidlc-plugin:aidlc-compliance-agent` is registered (Devin CLI/Desktop), dispatch the user's request to it as the task. In cloud sessions or when the profile is absent, continue inline.
2. **Inline fallback.** Read `<plugin>/agents/aidlc-compliance-agent.md` in full and adopt that persona. `<plugin>` = the plugin root, two levels above this file.
3. **Stage context.** This agent supports `feasibility`, `nfr-requirements`, `infrastructure-design` and `environment-provisioning`. If the request maps to one of those stages, load the stage file plus `aidlc-core/protocols/stage-protocol.md` and named modules and contribute as the stage's `support_agents` entry directs; otherwise perform the compliance analysis the user asked for. Follow `skills/aidlc/SKILL.md` for gates — HARD STOP at approval gates.
4. Treat `agents/` and `aidlc-core/` as read-only; write outputs to the project only.
