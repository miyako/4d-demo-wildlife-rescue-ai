//%attributes = {"invisible":true}
#DECLARE($animalID : Integer; $enclosureCode : Text) -> $result : Object

$result:=New object("ok"; False; "code"; "invalid"; "message"; "That intake or enclosure could not be found.")

var $animal : cs.AnimalsEntity:=ds.Animals.get($animalID)
If ($animal=Null)
	return $result
End if

var $enclosure : cs.EnclosuresEntity:=ds.Enclosures.query("code = :1"; $enclosureCode).first()
If ($enclosure=Null)
	return $result
End if

If ($animal.status#"Unassigned")
	$result.code:="alreadyAssigned"
	$result.message:="This animal already has a place. Use a new intake if care needs change."
	return $result
End if

START TRANSACTION

var $occupied : Integer:=ds.Animals.query("enclosureID = :1"; $enclosure.ID).length
If ($occupied>=$enclosure.capacity)
	CANCEL TRANSACTION
	$result.code:="capacity"
	$result.message:=$enclosure.code+" is full ("+String($occupied)+" of "+String($enclosure.capacity)+" places used). Choose an enclosure with a free place."
	$result.occupied:=$occupied
	$result.capacity:=$enclosure.capacity
	return $result
End if

$animal.enclosureID:=$enclosure.ID
$animal.status:="In care"
var $saved : Object:=$animal.save()
If (Not($saved.success))
	CANCEL TRANSACTION
	$result.code:="saveFailed"
	$result.message:="The placement was not saved. No occupancy was changed."
	return $result
End if

VALIDATE TRANSACTION
$result.ok:=True
$result.code:="assigned"
$result.message:=$animal.name+" is now in "+$enclosure.code+" ("+String(($occupied+1))+" of "+String($enclosure.capacity)+" places used)."
$result.occupied:=($occupied+1)
$result.capacity:=$enclosure.capacity
return $result
