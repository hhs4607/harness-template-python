# Mechanical Invariants

These are hard checks or expected conditions that should hold at all times unless explicitly waived.

## Repository Invariants
- `AGENTS.md` remains a concise map/TOC.
- `docs/index.md` exists and links to primary records.
- Execution plans are tracked under `docs/exec-plans/`.
- Completed work is archived to `docs/exec-plans/completed/`.

## Change Invariants
- Changes should be small and reversible.
- Significant decisions are documented in `docs/`.
- Unknown commands or tools are marked as `TODO`.

## Quality Invariants
- No contradictory guidance across core docs.
- Runbooks describe at least one local path for debugging and release.
- Open gaps are listed in `docs/tech-debt-tracker.md`.

## Automation Invariants
- If a manual workflow is repeated, add or update a script/skill (`TODO: define exact threshold`).
- CI checks should eventually enforce the highest-value invariants (`TODO`).

## Waiver Policy
- Temporary exceptions must include:
  - Reason
  - Owner
  - Expiry/review date (`TODO: define date format standard`)

