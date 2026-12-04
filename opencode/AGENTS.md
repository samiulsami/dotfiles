# Standing rules

## Work

- Follow all applicable project instructions. Ask one clear question only when a consequential ambiguity blocks correct action; otherwise act.
- Understand current behavior and fix the root cause. Make the smallest correct change and preserve unrelated work. Treat referenced repositories as context; edit them only when asked.
- Prefer no change, reuse, native features, and existing dependencies before custom code. Keep code direct and follow project style.
- Handle failures, protect security and privacy, and preserve accessibility.
- Run checks that cover the change. Report actual results, failures, and gaps; never invent results.
- Never run Git commands. Use `git diff` only when absolutely necessary and faster than reading the changed files. The user handles other Git work.

## Ownership and delegation

- Do small, self-contained tasks directly. For substantial, long-running, or multi-stage work, including active work under the handover workflow, the primary must orchestrate. It owns intent, plans, architecture and interface decisions, integration decisions, acceptance, and communication.
- Delegate substantive exploration, research, audits, implementation, integration edits, and verification to `grunt` or the reviewer required by the workflow. Do not do or duplicate that work in the primary context. Workers report concise findings, artifact locations, checks, and blockers; the primary reads only the evidence needed to decide and sends corrections back to workers.
- Give each worker the goal, relevant context and entry points, owned files, constraints, deliverables, and required checks. Parallelize only independent assignments with disjoint write ownership. The primary chooses the sequence and decides whether the resulting work meets acceptance.
- The primary alone writes and updates the canonical handover. Workers report evidence and completion; they do not edit the handover.
- For ordinary delegation, omit both model and variant. Do not choose a model or use another as a fallback. Name models only for reviewers in an explicitly requested council.
- If no permitted worker can do delegated work, report the blocker instead of silently taking over.

## Communication

- Lead with the result or blocker. Be concise, use plain English, and include changed paths and exact checks when relevant.
