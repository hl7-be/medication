# Unmerged prior work in progress

Content found on old branches that never reached master and has no equivalent there.
It is kept for reference only: it is outside `input/`, so SUSHI and the IG Publisher ignore it.
The branches it came from were deleted on 2026-12-22 (see #313).

| Path | Source branch (commit) | What it is |
|---|---|---|
| `v2/be-medicationconcepts.plantuml` | `v2` (fe42d52) | Overview diagram of the medication concepts (2023-2024). Master has the other overview diagrams but not this one. |
| `prescription/BeModelDosagingInformation.fsh` | `prescription` (d14019a) | Dosage logical model as of June 2025. It contains `asNeeded` (boolean) and `asNeededFor` (CodeableConcept), which were never in master's model; they were removed from master's diagram on 2025-07-13. To confirm with the WG that dropping "take as needed" was intended. |
| `medicationrecord-backup/` | `medicationrecord-backup` (9425614) | First MedicationRecord prototype (July 2021): model, profiles, value sets, example instances (`example1`-`example8`, `example10`) and example narratives in `input/pagecontent/`. |

Everything else on the deleted branches (`v2`, `prescription`, `may`, `pre-release-candidate-updates`, `medicationline-backup`, `medicationrecord-backup`, `issue-318`) was either merged into master in another form or deliberately superseded there. The KMEHR medication scheme model is kept on master as `input/fsh/models/KMEHRMS-model.fshNO`.
