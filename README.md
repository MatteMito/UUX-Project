# HPHP — Help People Help People

This Usability and User Experience Design course project studies how people use CUPweb. The redesign aims to help patients book healthcare appointments independently and caregivers assist them.

## Report and materials

- `hphp-project-report.typ`: report entry point and configuration for the Grape Suite seminar paper template.
- `phase-a/` through `phase-d/`: Typst chapters and phase checklists.
- `artefatti/`: supplementary materials selected for submission.
- `assets/`: report figures, including persona portraits and competency charts.
- `references/`: bibliography and citation style. Downloaded source copies are kept locally.
- `docs/`: course brief, project specifications and requirements traceability.
- `hphp-project-report.pdf`: compiled report.

## Build

Run `make report` or `make pdf` with Typst 0.15 or later. On the first build, Typst downloads `grape-suite:4.0.0` and any dependencies missing from its package cache. The build writes `hphp-project-report.pdf` to the repository root.

Set `TYPST` to use a different compiler executable.
