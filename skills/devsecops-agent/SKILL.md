---
name: devsecops-agent
description: "Run the AI-DLC DevSecOps Agent directly: threat modelling, security requirements, secure design review and security pipeline integration."
argument-hint: "[request or stage-slug]"
---

Invoke the AI-DLC agent **`aidlc-devsecops-agent`** directly. Do not route through the conductor or another agent.

1. **Dispatch.** If `run_subagent` is available and a subagent profile `aidlc-plugin:aidlc-devsecops-agent` is registered (Devin CLI/Desktop), dispatch the user's request to it as the task. In cloud sessions or when the profile is absent, continue inline.
2. **Inline fallback.** Read `<plugin>/agents/aidlc-devsecops-agent.md` in full and adopt that persona. `<plugin>` = the plugin root, two levels above this file.
3. **Stage context.** This agent supports `practices-discovery`, `nfr-requirements`, `infrastructure-design`, `build-and-test` and `environment-provisioning`. If the request maps to one of those stages, load the stage file plus `aidlc-core/protocols/stage-protocol.md` and named modules and contribute as the stage's `support_agents` entry directs; otherwise perform the security analysis the user asked for. Follow `skills/aidlc/SKILL.md` for gates — HARD STOP at approval gates.
4. Treat `agents/` and `aidlc-core/` as read-only; write outputs to the project only.
