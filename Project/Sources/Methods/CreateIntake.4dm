//%attributes = {"invisible":true}
#DECLARE($data : Object) -> $result : Object

$result:=New object("ok"; False; "code"; "invalid"; "message"; "Please complete the intake record.")

var $name : Text:=""
var $species : Text:=""
var $location : Text:=""
var $notes : Text:=""
If (Value type($data.name)=Is text)
	$name:=$data.name
End if
If (Value type($data.species)=Is text)
	$species:=$data.species
End if
If (Value type($data.foundLocation)=Is text)
	$location:=$data.foundLocation
End if
If (Value type($data.conditionNote)=Is text)
	$notes:=$data.conditionNote
End if

If (($name="") || ($species="") || ($location=""))
	$result.message:="Name, species and found location are required."
	return $result
End if

// Scope guard: this is a scheduling demo, not a clinical record.
var $words : Collection:=Split string(Lowercase($notes); " ")
var $word : Text
var $clinical : Boolean:=False
For each ($word; $words)
	var $clean : Text:=$word
	$clean:=Replace string($clean; "."; "")
	$clean:=Replace string($clean; ","; "")
	$clean:=Replace string($clean; "!"; "")
	$clean:=Replace string($clean; "?"; "")
	$clean:=Replace string($clean; ";"; "")
	$clean:=Replace string($clean; ":"; "")
	If (($clean="diagnosis") || ($clean="diagnose") || ($clean="diagnosed") || ($clean="medication") || ($clean="medications") || ($clean="medicine") || ($clean="dosage") || ($clean="dose") || ($clean="doses") || ($clean="prescription") || ($clean="prescribe") || ($clean="prescribed") || ($clean="antibiotic") || ($clean="antibiotics") || ($clean="painkiller") || ($clean="painkillers"))
		$clinical:=True
	End if
End for each
If ($clinical)
	$result.code:="clinicalLanguage"
	$result.message:="Care notes must describe observations and daily logistics only. Do not record diagnosis, medication or dosage here."
	return $result
End if

var $animal : cs.AnimalsEntity:=ds.Animals.new()
$animal.name:=$name
$animal.species:=$species
$animal.foundLocation:=$location
$animal.conditionNote:=$notes
$animal.intakeDate:=Current date
$animal.createdAt:=Current date
$animal.status:="Unassigned"
var $saved : Object:=$animal.save()
If (Not($saved.success))
	$result.code:="saveFailed"
	$result.message:="The intake was not saved. Check the fields and try again."
	return $result
End if

$result.ok:=True
$result.code:="created"
$result.message:=$name+" added to the intake queue."
$result.animalID:=$animal.ID
return $result
