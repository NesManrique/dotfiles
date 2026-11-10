---
name: commit-message
description: Create clear, repository-aware Git commit messages from the requested work or current diff. Use when the user asks for a commit message, wants changes committed, or invokes commit-message guidance.
---

# Commit Message

Create a proposed Git commit message that follows the user's request and the
repository's documented conventions.

## Instruction precedence

Apply guidance in this order:

1. The user's current request.
2. Repository-local instructions and configuration, including `AGENTS.md`,
   `CONTRIBUTING.md`, `README` guidance, commit templates, and commitlint
   configuration.
3. These default rules.
4. Recent commit history as a soft signal only.

Never treat historical style as a hard requirement. If the user or repository
explicitly chooses a new style, follow it even when older commits differ.

## Workflow

1. Inspect the relevant diff. Prefer `git diff --cached`; if nothing is
   staged, inspect the working-tree diff and the files named by the user.
2. Read applicable repository instructions and commit configuration. Do not
   search unrelated private or generated data.
3. If no explicit convention is found, glance at a small number of recent
   subjects to infer whether the repository uses plain subjects or a prefix
   such as Conventional Commits. Use that only as a default, not as a gate.
4. Identify the main purpose of the change and any important side effects.
   Do not enumerate every changed file.
5. Draft one recommended message, then validate it against the rules below.

## Default message rules

- Write the subject in the imperative mood: `Add`, `Fix`, `Update`, `Remove`,
  `Refactor`, or an equally direct verb.
- Aim for 50 characters or fewer. If a clear subject cannot fit, keep it
  concise and explain the detail in the body; do not truncate the subject.
- Capitalize the subject and do not end it with a period.
- If a repository convention uses a prefix, apply capitalization and
  imperative rules to the summary after the prefix according to that
  convention. For example, preserve `feat: add ...` when the repository uses
  standard lowercase Conventional Commit summaries.
- Omit the body for small, self-explanatory changes. Otherwise separate it
  from the subject with one blank line, wrap it near 72 characters, and focus
  on why the change was needed, consequences, compatibility, or risks.
- Use bullet points when they improve clarity. Keep bullets contiguous unless
  the repository has a different convention.
- Add issue or trailer references only when supplied by the user or clearly
  present in repository context. Never invent issue numbers.
- Never include raw financial, transaction, credential, or other private data.

## Output

Return the proposed message in a plain text code block, followed by a brief
note only if an assumption or convention materially affected the wording.
Do not run `git commit` unless the user explicitly asks for the commit and
the intended scope is clear.
