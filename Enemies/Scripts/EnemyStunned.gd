class_name EnemyStunned
extends Node

@export var enemyController: EnemyController

var stunned: bool

func SetStunned():
	enemyController.enemyMovement.LockMovement()
	enemyController.ForceStopAttacks()
	stunned = true

func RemoveStunned():
	enemyController.enemyMovement.UnlockMovement()
	enemyController.ForceStopAttacks()
	stunned = false
