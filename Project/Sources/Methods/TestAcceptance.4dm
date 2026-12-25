//%attributes = {"invisible":true}

SeedDemoData()

ASSERT (ds.Enclosures.all().length=3; "three seeded enclosures")
ASSERT (ds.Animals.all().length=6; "six seeded intakes")
ASSERT (ds.CareTasks.all().length=7; "seven seeded care tasks")
SeedDemoData()
ASSERT (ds.Enclosures.all().length=3; "seed rerun does not duplicate enclosures")
ASSERT (ds.Animals.all().length=6; "seed rerun does not duplicate intakes")
ASSERT (ds.CareTasks.all().length=7; "seed rerun does not duplicate tasks")

var $clover : cs.AnimalsEntity:=ds.Animals.query("name = :1"; "Clover").first()
var $willow : cs.EnclosuresEntity:=ds.Enclosures.query("code = :1"; "Willow Flight").first()
ASSERT ($clover#Null; "sample intake exists")
ASSERT ($willow#Null; "capacity-two enclosure exists")
ASSERT ($willow.capacity=2; "Willow Flight has capacity two")

var $placed : Object:=AssignIntakeToEnclosure($clover.ID; $willow.code)
ASSERT ($placed.ok; "sample intake placed in capacity-two enclosure")
ASSERT (ds.Animals.query("enclosureID = :1"; $willow.ID).length=2; "occupancy reaches two")

var $moss : cs.AnimalsEntity:=ds.Animals.query("name = :1"; "Moss").first()
var $refused : Object:=AssignIntakeToEnclosure($moss.ID; $willow.code)
ASSERT (Not($refused.ok); "third occupant refused")
ASSERT ($refused.code="capacity"; "refusal is explained as capacity")
ASSERT (ds.Animals.query("enclosureID = :1"; $willow.ID).length=2; "occupancy remains two")
ASSERT ($moss.status="Unassigned"; "refused intake is still unassigned")

var $feeding : cs.CareTasksEntity:=ds.CareTasks.query("animalID = :1 AND taskType = :2 AND status = :3"; $clover.ID; "Feeding"; "Open").first()
ASSERT ($feeding#Null; "open feeding task exists")
var $done : Object:=CompleteCareTask($feeding.ID; "QA carer")
ASSERT ($done.ok; "feeding task completed")
var $feedingCheck : cs.CareTasksEntity:=ds.CareTasks.get($feeding.ID)
ASSERT ($feedingCheck.status="Done"; "feeding task is marked done")

var $handover : Object:=GetHandoverData()
ASSERT ($handover.usedPlaces=5; "handover reports five used places")
ASSERT ($handover.freePlaces=1; "handover reports one open place")
ASSERT ($handover.remainingCount=4; "handover reports four remaining tasks")
ASSERT ($handover.occupancy.length=3; "handover reports all enclosures")

var $desk : Object:=New object()
LoadDeskForm($desk)
ASSERT ($desk.intakes.length=6; "desk intake collection loaded")
ASSERT ($desk.tasks.length=4; "desk task collection loaded")
ASSERT ($desk.enc2Code="Willow Flight"; "desk map card loaded")
ASSERT ($desk.kpiPlaces="1 free of 6"; "desk KPI computed")

var $blocked : Object:=CreateIntake(New object("name"; "Test"; "species"; "Finch"; "foundLocation"; "Test"; "conditionNote"; "Please prescribe an antibiotic dose"))
ASSERT (Not($blocked.ok); "clinical language is rejected in care notes")
ASSERT ($blocked.code="clinicalLanguage"; "scope guard identifies clinical language")

var $evidence : Object:=New object("trial"; "2026-12-25-wildlife-rescue"; "phase"; "acceptance"; "checks"; New collection("seed idempotent"; "capacity-two placement accepted"; "third occupant refused"; "feeding completed"; "handover computed"); "usedPlaces"; $handover.usedPlaces; "freePlaces"; $handover.freePlaces; "remainingTasks"; $handover.remainingCount; "occupancy"; $handover.occupancy; "remaining"; $handover.remainingTasks; "generatedAt"; $handover.generatedAt)
File("/PACKAGE/evidence/acceptance.json").setText(JSON Stringify($evidence; *))
LOG EVENT(Into system standard outputs; "PASS")
QUIT 4D
