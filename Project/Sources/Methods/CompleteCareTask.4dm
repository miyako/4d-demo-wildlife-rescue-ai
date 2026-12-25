//%attributes = {"invisible":true}
#DECLARE($taskID : Integer; $completedBy : Text) -> $result : Object

$result:=New object("ok"; False; "code"; "invalid"; "message"; "That care task could not be found.")
var $task : cs.CareTasksEntity:=ds.CareTasks.get($taskID)
If ($task=Null)
	return $result
End if

If ($task.status="Done")
	$result.ok:=True
	$result.code:="alreadyDone"
	$result.message:="This care task was already completed."
	return $result
End if

$task.status:="Done"
$task.completedBy:=$completedBy
$task.completedAt:=String(Current date; "yyyy-MM-dd")+" "+String(Current time; "HH:mm")
var $saved : Object:=$task.save()
If (Not($saved.success))
	$result.code:="saveFailed"
	$result.message:="The care task was not saved. Try again or note it for handover."
	return $result
End if

$result.ok:=True
$result.code:="completed"
$result.message:=$task.title+" marked complete for "+$task.completedBy+"."
return $result
