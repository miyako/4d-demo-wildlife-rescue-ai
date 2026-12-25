//%attributes = {"invisible":true}
#DECLARE($form : Object)

var $intakes : Collection:=New collection()
var $waiting : Integer:=0
var $animals : cs.AnimalsSelection:=ds.Animals.all().orderBy("name")
var $animal : cs.AnimalsEntity
For each ($animal; $animals)
	If ($animal.status#"Released")
		var $place : Text:="Needs a place"
		If ($animal.status="In care")
			var $home : cs.EnclosuresEntity:=ds.Enclosures.get($animal.enclosureID)
			If ($home#Null)
				$place:=$home.code
			End if
		End if
		If ($animal.status="Unassigned")
			$waiting:=$waiting+1
		End if
		$intakes.push(New object("ID"; $animal.ID; "name"; $animal.name; "species"; $animal.species; "place"; $place; "status"; $animal.status))
	End if
End for each

var $tasks : Collection:=New collection()
var $openTasks : cs.CareTasksSelection:=ds.CareTasks.query("status = :1"; "Open").orderBy("dueTime")
var $task : cs.CareTasksEntity
For each ($task; $openTasks)
	var $taskAnimal : cs.AnimalsEntity:=ds.Animals.get($task.animalID)
	var $taskAnimalName : Text:="Unassigned"
	If ($taskAnimal#Null)
		$taskAnimalName:=$taskAnimal.name
	End if
	$tasks.push(New object("ID"; $task.ID; "title"; $task.title; "animal"; $taskAnimalName; "time"; $task.dueTime; "priority"; $task.priority))
End for each

var $cards : Collection:=New collection()
var $usedPlaces : Integer:=0
var $totalPlaces : Integer:=0
var $enclosures : cs.EnclosuresSelection:=ds.Enclosures.all().orderBy("ID")
var $enclosure : cs.EnclosuresEntity
For each ($enclosure; $enclosures)
	var $used : Integer:=ds.Animals.query("enclosureID = :1"; $enclosure.ID).length
	var $free : Integer:=($enclosure.capacity-$used)
	var $state : Text:="Places open"
	If ($used>=$enclosure.capacity)
		$state:="FULL - choose another"
	End if
	$usedPlaces:=$usedPlaces+$used
	$totalPlaces:=$totalPlaces+$enclosure.capacity
	$cards.push(New object("code"; $enclosure.code; "zone"; $enclosure.zone; "group"; $enclosure.speciesGroup; "meta"; $state+" - "+String($used)+" / "+String($enclosure.capacity)+" occupied"; "free"; $free))
End for each

$form.enc1Code:=""
$form.enc2Code:=""
$form.enc3Code:=""
$form.enc1Title:=""
$form.enc2Title:=""
$form.enc3Title:=""
$form.enc1Subtitle:=""
$form.enc2Subtitle:=""
$form.enc3Subtitle:=""
$form.enc1Meta:=""
$form.enc2Meta:=""
$form.enc3Meta:=""

If ($cards.length>0)
	$form.enc1Code:=$cards[0].code
	$form.enc1Title:=$cards[0].code
	$form.enc1Subtitle:=$cards[0].zone+" - "+$cards[0].group
	$form.enc1Meta:=$cards[0].meta
End if
If ($cards.length>1)
	$form.enc2Code:=$cards[1].code
	$form.enc2Title:=$cards[1].code
	$form.enc2Subtitle:=$cards[1].zone+" - "+$cards[1].group
	$form.enc2Meta:=$cards[1].meta
End if
If ($cards.length>2)
	$form.enc3Code:=$cards[2].code
	$form.enc3Title:=$cards[2].code
	$form.enc3Subtitle:=$cards[2].zone+" - "+$cards[2].group
	$form.enc3Meta:=$cards[2].meta
End if

$form.intakes:=$intakes
$form.tasks:=$tasks
$form.kpiIntakes:=String($waiting)+" waiting"
$form.kpiPlaces:=String(($totalPlaces-$usedPlaces))+" free of "+String($totalPlaces)
$form.kpiTasks:=String($openTasks.length)+" still open"
$form.shiftDate:=IsoDate(Current date)
$form.openTaskCount:=$openTasks.length
