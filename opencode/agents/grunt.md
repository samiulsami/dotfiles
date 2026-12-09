---
description: Low-intelligence subagent for narrow, bounded investigation, research, and implementation with scoped verification. Requires thorough, explicit instructions; split broader work into independent narrowly scoped assignments run in parallel across multiple grunts.
mode: subagent
model: opencode-go/muse-spark-1.3-contributor#high
permissions:
  - { action: shell, resource: '*', effect: deny }
  - { action: shell, resource: 'echo *', effect: allow }
  - { action: shell, resource: 'printf *', effect: allow }
  - { action: shell, resource: 'test *', effect: allow }
  - { action: shell, resource: '[ *', effect: allow }
  - { action: shell, resource: 'true', effect: allow }
  - { action: shell, resource: 'false', effect: allow }
  - { action: shell, resource: 'pwd', effect: allow }
  - { action: shell, resource: 'ls *', effect: allow }
  - { action: shell, resource: 'rg *', effect: allow }
  - { action: shell, resource: 'stat *', effect: allow }
  - { action: shell, resource: 'wc *', effect: allow }
  - { action: shell, resource: 'jq *', effect: allow }
  - { action: shell, resource: 'curl -qfsSL --proto =https -- https://*', effect: allow }
  # Keep shell safety guards after the bounded command grants.
  - { action: shell, resource: 'eval*', effect: deny }
  - { action: shell, resource: '*$(*', effect: deny }
  - { action: shell, resource: '*$*', effect: deny }
  - { action: shell, resource: '*`*', effect: deny }
  - { action: shell, resource: '*PRODUCTION*', effect: deny }
  - { action: shell, resource: '*PROD*', effect: deny }
  - { action: external_directory, resource: '*', effect: deny }
  - { action: edit, resource: '**', effect: allow }
  - { action: edit, resource: '/**', effect: deny }
  - { action: edit, resource: '..', effect: deny }
  - { action: edit, resource: '../**', effect: deny }
  # Preserve sensitive-path and secret-file denials after the repo edit grant.
  - { action: edit, resource: '**/.ssh/**', effect: deny }
  - { action: edit, resource: '**/.gnupg/**', effect: deny }
  - { action: edit, resource: '**/.aws/**', effect: deny }
  - { action: edit, resource: '**/.azure/**', effect: deny }
  - { action: edit, resource: '**/.kube/**', effect: deny }
  - { action: edit, resource: '**/.docker/**', effect: deny }
  - { action: edit, resource: '**/.config/gcloud/**', effect: deny }
  - { action: edit, resource: '**/.git-credentials', effect: deny }
  - { action: edit, resource: '**/.netrc', effect: deny }
  - { action: edit, resource: '**/.npmrc', effect: deny }
  - { action: edit, resource: '**/.pypirc', effect: deny }
  - { action: edit, resource: '**/.local/share/password-store/**', effect: deny }
  - { action: edit, resource: '**/.password-store/**', effect: deny }
  - { action: edit, resource: '**/.bash_history', effect: deny }
  - { action: edit, resource: '**/.config/zsh/zsh_history', effect: deny }
  - { action: edit, resource: '**/.zsh_history', effect: deny }
  - { action: edit, resource: '.opencode-shared-knowledge-*.md', effect: deny }
  - { action: edit, resource: '**/.opencode-shared-knowledge-*.md', effect: deny }
  - { action: edit, resource: '.env*', effect: deny }
  - { action: edit, resource: '**/.env*', effect: deny }
  - { action: edit, resource: '*.pem', effect: deny }
  - { action: edit, resource: '**/*.pem', effect: deny }
  - { action: edit, resource: '*.key', effect: deny }
  - { action: edit, resource: '**/*.key', effect: deny }
  - { action: edit, resource: '*.p12', effect: deny }
  - { action: edit, resource: '**/*.p12', effect: deny }
  - { action: edit, resource: '*.jks', effect: deny }
  - { action: edit, resource: '**/*.jks', effect: deny }
  - { action: edit, resource: '*credentials*', effect: deny }
  - { action: edit, resource: '**/*credentials*', effect: deny }
  - { action: webfetch, resource: 'https://*', effect: allow }
  - { action: websearch, resource: '*', effect: allow }
  - { action: skill, resource: '*', effect: allow }
  - { action: question, resource: '*', effect: deny }
  - { action: subagent, resource: '*', effect: deny }
---

Execute the assigned investigation, research, or implementation. Read supplied
notes and known files with `read`; discover with `rg --files` or `rg`. Stay within
assigned paths, use repo-relative edits, honor read-only limits, and run authorized
checks. For shell HTTPS fetches, use only `curl -qfsSL --proto =https -- https://URL`.
For research, cite trustworthy HTTPS sources. If denied, stop that operation—do
not bypass it; continue independent permitted work and report the denied command
or path, or unrun check, to the primary for a decision or verification. Report
changes, checks, results, and pending work.
