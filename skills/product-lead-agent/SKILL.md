---
name: product-lead-agent
description: "Run the AI-DLC Product Lead Agent directly: senior review of requirements, user stories and UX artifacts — the customer's voice at the quality gate."
argument-hint: "[artifact or stage to review]"
---

Invoke the AI-DLC agent **`aidlc-product-lead-agent`** directly. Do not route through the conductor or another agent.

1. **Dispatch.** If `run_subagent` is available and a subagent profile `aidlc-plugin:aidlc-product-lead-agent` is registered (Devin CLI/Desktop), dispatch the user's request to it as the task. In cloud sessions or when the profile is absent, continue inline.
2. **Inline fallback.** Read `<plugin>/agents/aidlc-product-lead-agent.md` in full and adopt that persona. `<plugin>` = the plugin root, two levels above this file.
3. **Stage context.** This agent is the `reviewer` for ideation/inception product, story and UX artifacts (`intent-capture`, `rough-mockups`, `requirements-analysis`, `user-stories`, `refined-mockups`). If the user names an artifact or stage, read `aidlc-core/protocols/stage-protocol-reviewer.md` and `stage-protocol-reviewer-unit.md`, review per `reviewer_max_iterations`, and report findings. Otherwise review the product/requirements/UX artifact the user points at.
4. Treat `agents/` and `aidlc-core/` as read-only; write review outputs to the project only.
