# Trial notes — 2026-12-25-wildlife-rescue

## Environment

- macOS arm64, 4D 21.3 LTS build 100719.
- Project: `Project/WildlifeRescue.4DProject`, compatibility 2130.
- Canonical skills commit: `449dad8f341018fc8cea612004401faccf2012d1`.
- Working branch: `works/wildlife-rescue-care-desk`.

## Product choices

- Main desk is intentionally a three-column read: who needs a place, where they can go, what care remains.
- Enclosure cards are flat and spacious, with plain status language ("Places open" / "FULL - choose another") instead of alarm colour.
- A handover ribbon rather than a report prioritises four facts a next carer needs first: used places, open places, remaining tasks, completed tasks.
- Work on task completion did not introduce a confirmation dialog after the 4D 21.3 compiler rejected the `CONFIRM` expression used in an object method. Completing is a single explicit button action and the audit fields are visible in the handover.
- The scope guard was hardened with a simple word screen after a regex-based first attempt did not reject a test note. The final test asserts rejection before a record is created.

## Validation record

Final source was rechecked after the last edit. The outcome types are reported separately:

| Gate | Result |
|---|---|
| Catalog DTD | Pass on `Project/Sources/catalog.4DCatalog`; only the expected non-networked external DTD warning. |
| Form schema | Pass for `RescueDesk`, `NewIntake` and `Handover` with the 4D form schema. |
| 4D Analyzer | Final LSP validation reported zero diagnostics for every `.4dm` in the project. |
| Compile | `compileTest` wrote `success: true` and `errors: []`. Targets: arm64 macOS library and generic x86_64. |
| Runtime acceptance | `TestAcceptance` printed `PASS`; JSON evidence records 5 used places, 1 free place and 4 remaining tasks after the sample scenario. |
| Runtime reopen | `TestReopen` ran in a new process against the same data file and printed `PASS`; assignment, capacity count, completed feeding task and recalculated handover all persisted. |
| Startup smoke | A normal-startup run on tool4d reached the form-window call; after the window reference was typed as Integer, no runtime assertion was reported. tool4d's dialog behaviour is limited, so this is not a substitute for a GUI review. |
| Runtime screenshot | Captured from a real 4D process against the acceptance data (`evidence/rescue-desk.png`). The capture itself succeeded; visual inspection by a person is pending. |

The acceptance test also calls `SeedDemoData` a second time and asserts that the counts stay at 3 enclosures, 6 intakes and 7 tasks. It checks a test intake note containing clinical language is rejected. These give coverage beyond the literal acceptance path.

## Limitations / defects

1. The enclosure map has exactly three card slots, matching the three seeded enclosures. Additional enclosure rows would be stored but would not receive a card.
2. The handover's completed-task list is not limited to a single shift.
3. Interface strings and dynamic messages are inline English. Localized XLIFF resources were not built.
4. No reverse-assignment, deletion, task undo, authentication or multi-user contention strategy beyond the transactional capacity check.
5. Actual user and 4D developer reviews are pending and were not simulated.

## External image provider

The approved `llm-pi-ai-openrouter` image-only provider was not discoverable in the process environment (no provider/credential variable was available), and no external image call was made. The app instead ships original local vector artwork, `Resources/Images/rescue-emblem.svg`. The finished app works offline and stores no secret.

## Evidence paths

- Workspace: `/Users/miyako/Documents/GitHub/4d-brief-challenges/2026-12-25/apps/wildlife-rescue`
- Durable evidence: `/Users/miyako/Documents/GitHub/4d-brief-challenges/2026-12-25/evidence/wildlife-rescue`
- Sanitized evidence copied there: form/catalog/LSP outputs, compile JSON, acceptance and reopen logs + JSON, startup smoke log, and runtime screenshot.
