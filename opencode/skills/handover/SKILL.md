---
name: handover
description: Create or resume a handover only when the user explicitly requests a checkpoint, handoff, or continuity across explicitly requested long-running work, or when an active handover continues after a compaction.
---

# Handover

## Trigger

Use only for an explicit request for a handover, checkpoint, or handoff; to resume from one; or for continuity in explicitly requested long-running work. Complexity, an existing record, or a request to edit or discuss this skill is not enough.

## Record current state

- During active work, follow the mandatory delegation rules in `AGENTS.md`: the primary plans and decides; workers explore, implement, and verify. A checkpoint-only request does not require workers.
- The primary owns one canonical writable record. Follow an explicit path or project convention; otherwise reuse the single matching task record. Ask if several could match. If none exists, create `.opencode/tasks/<short-task-slug>/handover.md`. Never make a duplicate or overwrite unrelated content.
- The primary alone updates that record. Record each active batch's scope, owner, session ID, and expected evidence so a resumed primary can decide whether to resume it without replaying work.
- Read the record and save an initial checkpoint before substantive work. Across the root and its children, keep only resume-critical state: goal and constraints, decisions, implemented versus verified work, evidence needed next, blockers or unknowns, active owners and job IDs, output locations, completion owners, and the exact next action.
- Update at meaningful boundaries: before substantial work, after launches (record returned IDs and who handles completion), after results and checks, when scope or blockers change, and before pause, handoff, or final response. Do not checkpoint every tool call.
- If you cannot write the record, say the checkpoint is unsaved. Continue only within authorized work; never imply it was saved.

## Keep the ledger compact: split into a tree

- The canonical root stays the single entry point (the one `handover.md` path from above). Keep it under about 6 KB (`wc -c`). A single-file handover under that size remains valid.
- Keep directly in the root only the compact working checkpoint essential to resuming: goal/constraints, current status/owners/blockers, and the exact next action as applicable.
- Check the root's size every time you read it: on start, on resume, and after every compaction. If it is over the limit, consolidate then, before other work, while the context is still small. Consolidate only at those moments, or when the user asks.
- The primary alone consolidates, one section at a time: move that section's lines word for word, as they are on disk, into a focused child Markdown file; confirm every line arrived; then replace them at the parent with a concise topic description and a relative link to the child (relative to the linking file, so recursive nesting keeps working). Finish one section before starting the next, and re-read from disk after a compaction. Never retype, summarise or merge notes from memory while moving them. Delete a line without moving it only when a newer line replaces it or a child already holds the fact. Move details; do not duplicate them in the parent and do not orphan them without a link. Split a grown child the same way.
- Between consolidations, append new detail to the child it belongs to and keep only its current state in the root. Appending does not need the child opened.
- Open children ONLY when required and NEVER by default. After compaction or on resume, read only the canonical root by default (along with this skill and project instructions as needed). Open only the smallest relevant branch when its parent description indicates it is needed for the current next action; never recursively load the tree or reconstruct the whole ledger by default, and do not open linked ledger files just because they are listed — including during routine checkpointing. This avoids immediate post-compaction context bloat and resume loops.

## Continue across compaction

- Once explicitly activated, the handover stays active for that work until an explicit end condition below, across any number of compactions in the same session. A compaction is not a new activation and must not silently end the workflow; continuing after compaction does not need a fresh user request.
- Compaction is not a session handoff: compaction continues the same session with a lossy summary plus recent conversation; handoff starts a new session or resumes later. Both rehydrate from the same canonical record.
- Compaction is lossy; do not rely on conversation memory or this skill remaining in context (see https://opencode.ai/docs/compaction/ and https://opencode.ai/docs/skills/). Treat the canonical file as durable. Do not claim guaranteed preservation.
- First emit `Handover active: <exact path> — next: <exact next action>` when the initial checkpoint is saved. Carry that marker forward into every compaction summary, including when the input is already a summary; if post-compaction context lacks it, restate it immediately so the next compaction input contains it.
- Include the marker in relevant progress updates and restate it immediately after every compaction. A separate user-visible status at every checkpoint is not required; keep the record current at normal boundaries per above.
- After every compaction, before delegating to workers or resuming side effects, rehydrate and repeat for each later compaction: reload this skill by ID `handover` if its instructions are no longer present, then read project instructions and only the canonical root record, inspect only artifacts and job status required for the immediate next action (do not open linked ledger files just because they are listed), re-establish the exact next action, restate the marker, and check the root's size as described under Keep the ledger compact.
- If the marker is missing after compaction, recover only the known active workflow's record: check the explicit path or project convention, otherwise the single matching `.opencode/tasks/*/handover.md`. If exactly one record matches the active work, read it and restate its path before continuing. If zero or several could match, stop, say the state is unknown, and ask for the record path; do not invent state or create a duplicate.
- Persistence ends only when the work is marked done under Resume and finish, the user explicitly cancels the handover or long-running work, or the user gives an explicit superseding direction. Compaction, a model switch, a summary gap, or editing or discussing this skill never ends it.
- If the record cannot be read or the next action is unclear, say the state is unknown, do not invent it, and ask for the record path or resume direction before substantive work.

## Resume and finish

- On session handoff or resume, read project instructions and only the canonical root record, then inspect only current artifacts, evidence needed for the immediate next action, and job status. Do not open linked ledger files just because they are listed; the same root-only default applies during routine checkpointing. Preserve partial results. Mark unknown status as unknown.
- Establish what happened before replaying side effects. Replay only when needed and authorized.
- Before marking work done, compare the actual end state and checks with acceptance. Report what is implemented, what is verified, and any gaps. Mark done only when acceptance is met and requested follow-ups are complete or cancelled; otherwise leave the blocker and exact next action clear.
