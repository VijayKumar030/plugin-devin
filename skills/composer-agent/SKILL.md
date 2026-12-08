---
name: composer-agent
description: "Run the AI-DLC Composer Agent directly: estimate implementation entropy and compose the minimum viable AI-DLC workflow for a request."
argument-hint: "[request]"
---

Invoke the AI-DLC agent **`aidlc-composer-agent`** directly. Do not route through the conductor or another agent.

1. **Dispatch.** If `run_subagent` is available and a subagent profile `aidlc-plugin:aidlc-composer-agent` is registered (Devin CLI/Desktop), dispatch the user's request to it as the task. In cloud sessions or when the profile is absent, continue inline.
2. **Inline fallback.** Read `<plugin>/agents/aidlc-composer-agent.md` in full and adopt that persona, plus `<plugin>/aidlc-core/knowledge/aidlc-composer-agent/composing.md`. `<plugin>` = the plugin root, two levels above this file.
3. **Stage context.** The composer is used at `scope-definition` to tailor which of the 33 INDEX stages a request actually needs. If the user asks "which stages do I need" or wants a tailored workflow, produce the composed stage list and hand it to the `aidlc` conductor or `lifecycle` skill to execute — do not silently expand or shrink the run yourself.
4. Treat `agents/` and `aidlc-core/` as read-only; write outputs to the project only.
