//%attributes = {"invisible":true}

// Runs in a new process against the data file left by TestAcceptance.
var $clover : cs.AnimalsEntity:=ds.Animals.query("name = :1"; "Clover").first()
var $willow : cs.EnclosuresEntity:=ds.Enclosures.query("code = :1"; "Willow Flight").first()
ASSERT ($clover#Null; "reopened intake exists")
ASSERT ($clover.status="In care"; "placement survived reopening")
ASSERT ($clover.enclosureID=$willow.ID; "enclosure assignment survived reopening")
ASSERT (ds.Animals.query("enclosureID = :1"; $willow.ID).length=2; "occupancy survived reopening at two")

var $moss : cs.AnimalsEntity:=ds.Animals.query("name = :1"; "Moss").first()
ASSERT ($moss.status="Unassigned"; "refused third occupant stayed out")

var $feeding : cs.CareTasksEntity:=ds.CareTasks.query("animalID = :1 AND taskType = :2"; $clover.ID; "Feeding").first()
ASSERT ($feeding.status="Done"; "completed feeding survived reopening")

var $handover : Object:=GetHandoverData()
ASSERT ($handover.usedPlaces=5; "reopened handover reports five used places")
ASSERT ($handover.freePlaces=1; "reopened handover reports one free place")
ASSERT ($handover.remainingCount=4; "reopened handover reports four remaining tasks")
ASSERT ($clover.name="Clover"; "reopened animal name is intact")

var $evidence : Object:=New object("trial"; "2026-12-25-wildlife-rescue"; "phase"; "reopen"; "checks"; New collection("assignment persisted"; "capacity persisted"; "completed task persisted"; "handover recalculated after reopening"); "usedPlaces"; $handover.usedPlaces; "freePlaces"; $handover.freePlaces; "remainingTasks"; $handover.remainingCount; "occupancy"; $handover.occupancy; "remaining"; $handover.remainingTasks; "generatedAt"; $handover.generatedAt)
File("/PACKAGE/evidence/reopen.json").setText(JSON Stringify($evidence; *))
LOG EVENT(Into system standard outputs; "PASS")
QUIT 4D
