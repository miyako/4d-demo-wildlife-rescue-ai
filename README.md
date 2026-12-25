# Wildlife Rescue Care Desk

A small 4D 21.3 LTS application for a fictional wildlife rescue centre. It brings intake, enclosure assignment, non-medical care tasks and a calm shift-handover ribbon into one view.

The app is a care scheduling demo. It records observations and daily logistics only; it does not diagnose, recommend medication or track animals live.

## Run

Open the project in 4D:

```bash
open -a "/Applications/4D 21.3 LTS (100719)/4D.app" \
  "$PWD/Project/WildlifeRescue.4DProject"
```

Or launch the executable form directly:

```bash
"/Applications/4D 21.3 LTS (100719)/4D.app/Contents/MacOS/4D" \
  --project "$PWD/Project/WildlifeRescue.4DProject"
```

On first launch, an empty database is seeded with three enclosures, six fictional intakes and seven care tasks. Existing data is never overwritten; a seed marker makes later launches idempotent.

## Acceptance walkthrough

1. Select **Clover** in the intake queue.
2. Use **Assign here** on **Willow Flight** (capacity 2, currently 1 occupant). Willow Flight becomes 2 / 2.
3. Select **Moss** and use **Assign here** on Willow Flight again. The request is rejected because the third place is unavailable; Moss remains unassigned.
4. Select Clover's open **Feeding** task and choose **Complete selected task**.
5. Choose **Open shift handover**. The ribbon shows current occupancy, the remaining tasks (four), places open (one) and completed tasks.
6. Quit and reopen the app. The same occupancy, completed feeding task and handover values are recalculated from the stored data.

The **How to use** button repeats these steps in-app.

## Rules implemented

- **Capacity is enforced by data.** `AssignIntakeToEnclosure` counts current occupants inside a transaction and refuses a placement when `occupied >= capacity`. A refused animal remains unassigned.
- **Care is non-medical.** Intake notes are screened for diagnosis, medication, dosage and prescription language. Such notes are rejected with a scope message.
- **Handover is live.** Occupancy, remaining tasks, completed tasks and open places are recalculated from the database each time the handover opens.
- **Seed is safe.** `SeedDemoData` uses an `AppMeta` marker and only seeds a database whose three tables are empty. Existing data without a marker is left alone.
- **Task audit.** Completing a task stores a time and a simple "Shift carer" attribution; the completion is not a clinical record.

## Sample data

Enclosures: Alder Run (Woodland, 2), Willow Flight (Aviary, 2), Brook Bank (Wetland, 2).

Intakes: Clover (Rabbit, unassigned), Moss (Frog, unassigned), Bramble (Fox, Alder Run), Sorrel (Fallow deer, Alder Run), Wren (Kestrel, Willow Flight), Hazel (Hedgehog, Brook Bank).

## Layout

- `RescueDesk` — main three-column desk: intake queue, enclosure cards, open care tasks. The custom buttons map to three capacity-two enclosures; the seed uses exactly three.
- `NewIntake` — modal intake form for name, species, found location and a non-clinical care note.
- `Handover` — modal shift-handover ribbon with occupancy, remaining and completed task lists.

## Validation

```bash
# Form schema
tools/4dform/boon <formsSchema.json> Project/Sources/Forms/*/form.4DForm

# Analyzer diagnostics
tools/4dlsp/tool4d-lsp-stdio validate --workspace "$PWD/Project" \
  "$PWD"/Project/Sources/Methods/*.4dm

# Compile
"/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d" \
  --project "$PWD/Project/WildlifeRescue.4DProject" \
  --dataless --skip-onstartup --startup-method=compileTest

# Acceptance, then reopen in a second process
TOOL="/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d"
"$TOOL" --project "$PWD/Project/WildlifeRescue.4DProject" \
  --data "$PWD/Data/WildlifeRescue.4DD" --create-data --skip-onstartup \
  --startup-method=TestAcceptance
"$TOOL" --project "$PWD/Project/WildlifeRescue.4DProject" \
  --data "$PWD/Data/WildlifeRescue.4DD" --skip-onstartup \
  --startup-method=TestReopen
```

The test methods issue `PASS` only after all assertions. Evidence JSON, logs and a runtime screenshot are copied to the trial evidence directory; generated data, logs and build output are not committed.

## Artwork

The single illustration is the original local SVG leaf-and-fox emblem in `Resources/Images/rescue-emblem.svg`. The approved image provider and credentials were not available to this session, so no external image was generated. Species names, enclosure group names and open/full status labels supply the species-aware text cues.

## Known limits

- Three enclosure cards fit the demo; additional enclosure records would need more UI cards or a scrollable map.
- The completed-task list shows all completed sample tasks, not only one shift.
- English-only inline interface text; no XLIFF localization catalog yet.
- There is no reverse-assignment or task-undo control in the UI.
- Actual user and 4D developer reviews have not been performed.
