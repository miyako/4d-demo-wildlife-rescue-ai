//%attributes = {"invisible":true}

// Non-destructive, idempotent sample data. Seed only an empty database with no marker.
var $marker : cs.AppMetaSelection:=ds.AppMeta.query("metaKey = :1"; "seedVersion")
If ($marker.length>0)
	return
End if

If ((ds.Animals.all().length+ds.Enclosures.all().length+ds.CareTasks.all().length)>0)
	// Existing records without a seed marker are never overwritten.
	return
End if

var $ok : Boolean:=True
var $today : Date:=Current date

START TRANSACTION

var $enclosure : cs.EnclosuresEntity
$enclosure:=ds.Enclosures.new()
$enclosure.code:="Alder Run"
$enclosure.zone:="Woodland"
$enclosure.capacity:=2
$enclosure.speciesGroup:="Mammals"
$enclosure.notes:="Quiet, soft-ground run for foxes. Two places."
$enclosure.save()

$enclosure:=ds.Enclosures.new()
$enclosure.code:="Willow Flight"
$enclosure.zone:="Aviary"
$enclosure.capacity:=2
$enclosure.speciesGroup:="Birds"
$enclosure.notes:="Sheltered flight with two perch places."
$enclosure.save()

$enclosure:=ds.Enclosures.new()
$enclosure.code:="Brook Bank"
$enclosure.zone:="Wetland"
$enclosure.capacity:=2
$enclosure.speciesGroup:="Mixed"
$enclosure.notes:="Calm bank for hedgehogs and small rescues."
$enclosure.save()

var $alder : cs.EnclosuresEntity:=ds.Enclosures.query("code = :1"; "Alder Run").first()
var $willow : cs.EnclosuresEntity:=ds.Enclosures.query("code = :1"; "Willow Flight").first()
var $brook : cs.EnclosuresEntity:=ds.Enclosures.query("code = :1"; "Brook Bank").first()

var $animal : cs.AnimalsEntity
$animal:=ds.Animals.new()
$animal.name:="Clover"
$animal.species:="Rabbit"
$animal.intakeDate:=$today
$animal.foundLocation:="Meadow Lane hedge"
$animal.conditionNote:="Bright and hopping. Needs a calm place and leafy greens."
$animal.status:="Unassigned"
$animal.createdAt:=$today
$animal.save()

$animal:=ds.Animals.new()
$animal.name:="Moss"
$animal.species:="Frog"
$animal.intakeDate:=$today
$animal.foundLocation:="Brook Bank footpath"
$animal.conditionNote:="Found beside a drained drain. Keep cool and quiet."
$animal.status:="Unassigned"
$animal.createdAt:=$today
$animal.save()

$animal:=ds.Animals.new()
$animal.name:="Bramble"
$animal.species:="Fox"
$animal.intakeDate:=$today
$animal.foundLocation:="Alder copse"
$animal.conditionNote:="Alert but thin. Prefers the shaded corner."
$animal.status:="In care"
$animal.enclosureID:=$alder.ID
$animal.createdAt:=$today
$animal.save()

$animal:=ds.Animals.new()
$animal.name:="Sorrel"
$animal.species:="Fallow deer"
$animal.intakeDate:=$today
$animal.foundLocation:="Orchard boundary"
$animal.conditionNote:="Steady on feet. Needs a quiet companion space."
$animal.status:="In care"
$animal.enclosureID:=$alder.ID
$animal.createdAt:=$today
$animal.save()

$animal:=ds.Animals.new()
$animal.name:="Wren"
$animal.species:="Kestrel"
$animal.intakeDate:=$today
$animal.foundLocation:="Willow lane"
$animal.conditionNote:="Perching well. Flight practice only under supervision."
$animal.status:="In care"
$animal.enclosureID:=$willow.ID
$animal.createdAt:=$today
$animal.save()

$animal:=ds.Animals.new()
$animal.name:="Hazel"
$animal.species:="Hedgehog"
$animal.intakeDate:=$today
$animal.foundLocation:="Brook Bank garden"
$animal.conditionNote:="Curled but responsive. Keep warm and calm."
$animal.status:="In care"
$animal.enclosureID:=$brook.ID
$animal.createdAt:=$today
$animal.save()

var $clover : cs.AnimalsEntity:=ds.Animals.query("name = :1"; "Clover").first()
var $wren : cs.AnimalsEntity:=ds.Animals.query("name = :1"; "Wren").first()
var $bramble : cs.AnimalsEntity:=ds.Animals.query("name = :1"; "Bramble").first()
var $sorrel : cs.AnimalsEntity:=ds.Animals.query("name = :1"; "Sorrel").first()
var $hazel : cs.AnimalsEntity:=ds.Animals.query("name = :1"; "Hazel").first()

var $task : cs.CareTasksEntity
$task:=ds.CareTasks.new()
$task.animalID:=$clover.ID
$task.taskType:="Feeding"
$task.title:="Leafy greens and fresh water"
$task.dueDate:=$today
$task.dueTime:="09:00"
$task.priority:="Normal"
$task.status:="Open"
$task.notes:="Non-medical feeding care only."
$task.save()

$task:=ds.CareTasks.new()
$task.animalID:=$wren.ID
$task.taskType:="Feeding"
$task.title:="Quail portion and water"
$task.dueDate:=$today
$task.dueTime:="07:30"
$task.priority:="High"
$task.status:="Open"
$task.notes:="Offer from the left perch, then step back."
$task.save()

$task:=ds.CareTasks.new()
$task.animalID:=$wren.ID
$task.taskType:="Enrichment"
$task.title:="Perch and branch swap"
$task.dueDate:=$today
$task.dueTime:="14:00"
$task.priority:="Normal"
$task.status:="Open"
$task.notes:="Rotate the willow branches to keep the flight interesting."
$task.save()

$task:=ds.CareTasks.new()
$task.animalID:=$bramble.ID
$task.taskType:="Feeding"
$task.title:="Fox supper and water"
$task.dueDate:=$today
$task.dueTime:="17:30"
$task.priority:="Normal"
$task.status:="Done"
$task.completedAt:="08:10"
$task.completedBy:="M. Ito"
$task.notes:="Normal diet, handover notes only."
$task.save()

$task:=ds.CareTasks.new()
$task.animalID:=$bramble.ID
$task.taskType:="Cleaning"
$task.title:="Refresh water and bedding"
$task.dueDate:=$today
$task.dueTime:="11:00"
$task.priority:="Normal"
$task.status:="Open"
$task.notes:="Use the shaded entrance so the run stays calm."
$task.save()

$task:=ds.CareTasks.new()
$task.animalID:=$sorrel.ID
$task.taskType:="Weighing"
$task.title:="Morning weigh-in"
$task.dueDate:=$today
$task.dueTime:="10:00"
$task.priority:="Normal"
$task.status:="Done"
$task.completedAt:="08:25"
$task.completedBy:="M. Ito"
$task.notes:="Weight logged on the paper chart, not entered here."
$task.save()

$task:=ds.CareTasks.new()
$task.animalID:=$hazel.ID
$task.taskType:="Feeding"
$task.title:="Hedgehog mix and water"
$task.dueDate:=$today
$task.dueTime:="12:00"
$task.priority:="Normal"
$task.status:="Open"
$task.notes:="Non-medical feeding care only."
$task.save()

var $metadata : cs.AppMetaEntity:=ds.AppMeta.new()
$metadata.metaKey:="seedVersion"
$metadata.metaValue:="1"
If (Not($metadata.save().success))
	$ok:=False
End if

If ($ok)
	VALIDATE TRANSACTION
Else
	CANCEL TRANSACTION
End if
