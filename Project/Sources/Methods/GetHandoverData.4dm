//%attributes = {"invisible":true}
#DECLARE() -> $handover : Object

$handover:=New object()
var $occupancy : Collection:=New collection()
var $remaining : Collection:=New collection()
var $finished : Collection:=New collection()
var $usedPlaces : Integer:=0
var $totalPlaces : Integer:=0

var $enclosures : cs.EnclosuresSelection:=ds.Enclosures.all().orderBy("ID")
var $enclosure : cs.EnclosuresEntity
For each ($enclosure; $enclosures)
	var $used : Integer:=ds.Animals.query("enclosureID = :1"; $enclosure.ID).length
	var $free : Integer:=($enclosure.capacity-$used)
	var $state : Text:="Places open"
	If ($used>=$enclosure.capacity)
		$state:="Full"
	End if
	$usedPlaces:=$usedPlaces+$used
	$totalPlaces:=$totalPlaces+$enclosure.capacity
	$occupancy.push(New object("code"; $enclosure.code; "zone"; $enclosure.zone; "group"; $enclosure.speciesGroup; "spots"; String($used)+" / "+String($enclosure.capacity); "state"; $state; "note"; $enclosure.notes))
End for each

var $openSelections : cs.CareTasksSelection:=ds.CareTasks.query("status = :1"; "Open").orderBy("dueTime")
var $task : cs.CareTasksEntity
For each ($task; $openSelections)
	var $animal : cs.AnimalsEntity:=ds.Animals.get($task.animalID)
	var $animalName : Text:="Unassigned"
	If ($animal#Null)
		$animalName:=$animal.name
	End if
	$remaining.push(New object("title"; $task.title; "type"; $task.taskType; "animal"; $animalName; "time"; $task.dueTime; "priority"; $task.priority))
End for each

var $doneSelections : cs.CareTasksSelection:=ds.CareTasks.query("status = :1"; "Done").orderBy("dueTime")
For each ($task; $doneSelections)
	var $doneAnimal : cs.AnimalsEntity:=ds.Animals.get($task.animalID)
	var $doneAnimalName : Text:="Unassigned"
	If ($doneAnimal#Null)
		$doneAnimalName:=$doneAnimal.name
	End if
	$finished.push(New object("title"; $task.title; "type"; $task.taskType; "animal"; $doneAnimalName; "by"; $task.completedBy; "at"; $task.completedAt))
End for each

var $waiting : Integer:=ds.Animals.query("status = :1"; "Unassigned").length
var $freePlaces : Integer:=($totalPlaces-$usedPlaces)
var $headline : Text:=""
If ($freePlaces=0)
	$headline:="All enclosure places are occupied. Place new intakes only after a safe transfer."
Else
	$headline:=String($freePlaces)+" enclosure place(s) open; "+String($openSelections.length)+" care task(s) remain for the next carer."
End if

$handover.shiftLabel:="Day shift - "+IsoDate(Current date)
$handover.generatedAt:="Prepared "+IsoDate(Current date)+" at "+String(Current time)
$handover.headline:=$headline
$handover.usedPlaces:=$usedPlaces
$handover.totalPlaces:=$totalPlaces
$handover.freePlaces:=$freePlaces
$handover.waitingIntakes:=$waiting
$handover.remainingCount:=$openSelections.length
$handover.finishedCount:=$doneSelections.length
$handover.occupancy:=$occupancy
$handover.remainingTasks:=$remaining
$handover.finishedTasks:=$finished
$handover.safetyNote:="Scheduling and daily care only. This handover does not contain diagnosis, medication advice or live animal tracking."
return $handover
