# Execution Loop

This project uses a repeat-until-done loop inspired by agent loop design.
The goal is to keep working in small, verifiable batches until v1 is complete.

## Loop rules
1. Read `PLANS.md`, `AGENTS.md`, and `work/STATE.json`.
2. Pick the smallest next batch that moves the project toward "definition_of_done".
3. Execute the batch, keeping changes reviewable.
4. Record progress and update `work/STATE.json`.
5. Repeat.

## Progress checks
- Each loop must produce at least one tangible artifact: a chapter file, diagram, or updated reference.
- If no progress is possible, log the block in `work/STATE.json` and ask for guidance.

## Safety guards
- Avoid infinite churn: if two consecutive loops cannot advance, stop and report blockers.
- Do not invent sources or licenses for images.

## Sources
Reference: OpenClaw agent loop and retry policies.
- https://docs.openclaw.ai/concepts/agent-loop
- https://docs.openclaw.ai/concepts/retry

