---
name: handover
description: Create or resume a handover only when the user explicitly requests a checkpoint, handoff, or continuity across explicitly requested long-running work.
---

# Handover

## Trigger

Use only for an explicit request for a handover, checkpoint, or handoff; to resume from one; or for continuity in explicitly requested long-running work. Complexity, an existing record, or a request to edit or discuss this skill is not enough.

## Record current state

- During active work, follow the mandatory delegation rules in `AGENTS.md`: the primary plans and decides; workers explore, implement, and verify. A checkpoint-only request does not require workers.
- The primary owns one canonical writable record. Follow an explicit path or project convention; otherwise reuse the single matching task record. Ask if several could match. If none exists, create `.opencode/tasks/<short-task-slug>/handover.md`. Never make a duplicate or overwrite unrelated content.
- The primary alone updates that record. Record each active batch's scope, owner, session ID, and expected evidence so a resumed primary can decide whether to resume it without replaying work.
- Read the record and save an initial checkpoint before substantive work. Keep only resume-critical state: goal and constraints, decisions, implemented versus verified work, evidence needed next, blockers or unknowns, active owners and job IDs, output locations, completion owners, and the exact next action.
- Update at meaningful boundaries: before substantial work, after launches (record returned IDs and who handles completion), after results and checks, when scope or blockers change, and before pause, handoff, or final response. Do not checkpoint every tool call.
- If you cannot write the record, say the checkpoint is unsaved. Continue only within authorized work; never imply it was saved.

## Resume and finish

- On resume, read project instructions and the record, then inspect current artifacts, evidence needed for the next action, and job status. Preserve partial results. Mark unknown status as unknown.
- Establish what happened before replaying side effects. Replay only when needed and authorized.
- Before marking work done, compare the actual end state and checks with acceptance. Report what is implemented, what is verified, and any gaps. Mark done only when acceptance is met and requested follow-ups are complete or cancelled; otherwise leave the blocker and exact next action clear.
