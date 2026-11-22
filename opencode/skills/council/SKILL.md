---
name: council
description: Run one three-reviewer council only when the user explicitly requests a council review; finish named pending work first when requested.
---

# Council review

## Trigger and timing

An ordinary request for a review does not start a council. Run one wave only after the user explicitly requests a council review. If asked to run it after pending work, finish that work and its required checks first. If blocked, report the blocker and wait; follow any later change to timing or scope. Do not repeat a wave to seek consensus.

## Reviewers

Use these reviewers unless the user explicitly changes the roster:

- MiMo 2.6 Flash: `opencode-go/mimo-v2.6-flash`
- DeepSeek 4.1 Flash: `opencode-go/deepseek-v4.1-flash#max`
- Muse Spark 1.3 Contributor: `opencode-go/muse-spark-1.3-contributor#xhigh`

Only after an explicit council request, use model lookup filtered to provider `opencode-go` with `all: true` to verify these pinned IDs and their supported effort. Do not guess suffixes or substitute another model or provider. If a requested reviewer cannot be used, report the reduced coverage. Use no effort suffix where none is listed.

## Run the review

- Define the target, requirements, and whether fixes are authorized. Give each reviewer the same baseline, relevant context, and read-only scope. Keep the reviewed inputs stable during the wave.
- Launch one independent `grunt` per reviewer in parallel with the specified model. Reviewers inspect relevant files and report evidence; they do not edit, run project workflows, delegate, or call other models. The primary runs checks with side effects.
- Ask for concrete defects with location, failing scenario, evidence, impact, and smallest fix. Separate unknowns from findings. If there are none, report `No findings.`
- Track reviewer IDs in the current task record or conversation; confirm completion before resuming. Do not launch replacements just because a reply was interrupted.

## Adjudicate and report

The primary inspects findings and evidence, reproduces issues when feasible, and accepts, rejects, or leaves material findings unresolved with reasons. Agreement is not proof. Apply only supported fixes that are authorized, review the actual changes, and run relevant checks. Report findings and adjudication, observed reviewer settings when available, fixes, check results, and remaining gaps. Do not imply unverified settings or checks.
