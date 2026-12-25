# Wildlife Rescue Care Desk

> `4d-demo-wildlife-rescue-ai` — a fully automated 4D back-office demo built from a business brief.

A 4D back-office app for a fictional wildlife rescue centre: intake queue, enclosure capacity cards, non-medical care tasks and a shift-handover ribbon.

**Challenge commit:** `44736e7e` (original application commit before this README was assembled)
**Brief:** Wildlife rescue: care handover
**Built:** 2026-12-25 on macOS arm64 with 4D 21.3 LTS (build 100719)

## Screenshots

![Rescue Desk as rendered by the running 4D application.](docs/screenshots/rescue-desk.png)

*Rescue Desk as rendered by the running 4D application.*

## Business brief

## 7. Wildlife rescue: care handover

A fictional rescue centre needs clearer daily handovers for animals and
enclosures. Build intake, enclosure assignment and non-medical care-task
completion. Consider an enclosure map and a calm shift-handover ribbon
with species-aware illustration and text status cues.

**Acceptance:** Assign a sample intake to an enclosure with capacity two,
reject a third occupant, complete a feeding task and produce a handover
showing remaining tasks and current occupancy after reopening.
**Defer:** Veterinary diagnosis, medication recommendations and live animal
tracking; this is a scheduling demo, not a clinical system.
**Learning focus:** Capacity constraints and safety-conscious scope boundaries.

## How this project was created — fully automated, from brief to 4D app

This application was produced in one autonomous run of the **`create-new-application-from-brief`** challenge. A human organizer selected the brief, fixed the isolated workspace, pinned the skillset commit, supplied the runtime, deadline, evidence destination and (optionally) an image-generation provider. From that point, the agent did the design, coding, schema, sample data, tutorial, validation and evidence without manual code edits.

The run followed the challenge's own contract:

1. **Preflight** — initialize Git, inspect the target 4D runtime, record the skillset commit and the supported 4D version.
2. **Sketch and design** — summarize the operator and daily pain, sketch two interaction concepts, pick one, and define the smallest valuable end-to-end workflow.
3. **Build** — create the 4D project (catalog, ORDA data layer, forms, startup method, methods, CSS/SVG), deterministic synthetic sample data, non-destructive startup seeding, and an in-app tutorial.
4. **Validate** — run syntax diagnostics, schema/form checks, a real whole-project compile, and runtime acceptance/reopen tests. Each gate is recorded separately; static previews are labelled as previews.
5. **Hand off** — commit source and trial notes, retain sanitized evidence outside the workspace, and report defects, untested paths and limitations honestly.

### Agent and harness

- **Model:** Particle-1 (`freepi/particle`), served by the FreePi provider. One autonomous agent session per brief.
- **Agent harness:** DeepSeek Harness, FreePi Desktop profile (web GUI session).
- **Independence:** the challenge agent was the sole designer and developer. No coding or design was delegated to other agents or models. The optional image-only endpoint was the only permitted external model use; **0 image-generation calls were made** — all artwork is original local SVG/form design.
- **Run date:** 2026-12-25.
- **Skillset:** `miyako/skills` at commit `449dad8f341018fc8cea612004401faccf2012d1` (branch `miyako-application-brief-skill`).

### Skills referenced

The run was governed by `create-new-application-from-brief` and routed implementation and validation through the canonical 4D skills named in its route table, including:

`create-new-application-from-brief`, `4dproject`, `4dtools`, `4dcomponents`, `4dcatalog`, `4dorda`, `4dstartup`, `4dform`, `4dmethods`, `4dcss`, `polish-ui-pass`, `4dlang`, `4dlsp`, `4dcompile-errors`, `4dcli`, `4dlocalise`, `demo-sample-data`, `demo-data-distribution`, `demo-shareable-repo`.

### Run statistics

Measured from the harness session record for this brief (a single turn):

| Metric | Value |
|---|---|
| Total tokens processed | 10,866,681 |
| — uncached input tokens | 286,158 |
| — cached input tokens (cache read) | 10,485,504 |
| — output tokens | 95,019 |
| Actual working time | 20m 32s (model 17m 34s + tools 2m 58s) |
| Agent steps | 126 |
| Agent turns | 1 |

The **actual working time** is the agent's model time plus tool execution time from the harness statistics, not the elapsed wall-clock duration. Token counts include cached prompt reads that dominate long autonomous runs.

### Validation at handoff

- 4D analyzer reported zero diagnostics; whole-project compile success.
- Acceptance test PASS and reopen test PASS in separate processes.
- Real 4D runtime screenshot captured (rescue-desk.png).
- Scope guard rejects diagnosis/medication/dosage text.

The application documentation, launch instructions, tutorial, design notes and full validation evidence are preserved in this repository. The original project README follows below.

---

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
