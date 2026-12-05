# HPHP — Help People Help People

HPHP is a Usability and User Experience Design course project on CUPweb, Emilia-Romagna’s online healthcare booking service. The redesign focuses on desktop use and aims to help older adults book appointments independently and family caregivers support them, including remotely.

## Report and repository structure

- [hphp-report.typ](hphp-report.typ) is the Typst report entry point. The four chapters and their checklists are in [Phase A](phase-a/), [Phase B](phase-b/), [Phase C](phase-c/) and [Phase D](phase-d/).
- [artefatti/](artefatti/) contains the supplementary materials selected for submission.
  - [Phase A](artefatti/fase-a/) contains the assessment workbook, interview guide, test protocol, screenshots and SUS responses.
  - [Phase B](artefatti/fase-b/) contains the personas and cast workbook.
  - [Phase C](artefatti/fase-c/) contains blueprints, wireframes, before-and-after comparisons and design decisions.
  - [Phase D](artefatti/fase-d/) contains the redesign test workbook.
- [assets/](assets/) contains the charts and persona portraits used in the report.
- [references/](references/) contains the bibliographies and citation style. Downloaded source copies are kept locally in `references/downloaded/`.
- [docs/](docs/) contains the [course brief](docs/hphp-course-project-2026.pdf), project specifications and [requirements traceability matrix](docs/requirements-traceability.html).

## Build the report

Run this command from the repository root with Typst 0.15 or later.

```sh
make pdf
```

The build produces `hphp-report.pdf` in the repository root. The generated PDF and downloaded source copies are ignored by Git. On the first build, Typst downloads `grape-suite:4.0.0` and any dependencies missing from its package cache. Set `TYPST` to use a different compiler executable.
