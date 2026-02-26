# Quality Score

Use this lightweight rubric to evaluate readiness of major changes.

## Rubric (0-2 each, total 10)
- Documentation clarity:
  - `0` missing/outdated docs
  - `1` partial docs
  - `2` clear, linked, current docs
- Mechanical compliance:
  - `0` invariants ignored
  - `1` partial compliance
  - `2` full compliance or documented waiver
- Operational readiness:
  - `0` no runbook updates
  - `1` runbook unclear/incomplete
  - `2` runbook updated with actionable steps
- Risk visibility:
  - `0` risks not tracked
  - `1` some risks tracked
  - `2` risks and debt logged with owners/TODOs
- Reproducibility:
  - `0` work cannot be repeated
  - `1` repeatability depends on memory
  - `2` repeatable via docs/scripts/skills

## Suggested Thresholds
- `9-10`: Ready to ship
- `7-8`: Ship with tracked follow-ups
- `<=6`: Improve before release

## TODO List
- Define mandatory minimum score by change type.
- Define who can approve exceptions.
- Add CI job to compute/check rubric inputs where possible.
- Add templates for attaching rubric to plans/PRs.

