class_name EnemyRepelled
extends Node

@export var enemyController: EnemyController
@export var repelledDivider: float = 1
var repelledActive: bool
var repelledTimer: float
var repelledSpeed: float
var currentRepelledDistance: float
var currentRepelledDuration: float
var repelledDirection: Vector2

func _physics_process(delta):
	RepelledTimer(delta)

func SetRepelled(repelDistance: float, repelDirection: Vector2, repelTime: float):
	currentRepelledDistance = repelDistance
	currentRepelledDuration = repelTime
	repelledTimer = repelTime
	repelledDirection = repelDirection
	repelledSpeed = repelDistance / repelTime
	repelledSpeed = repelledSpeed / repelledDivider
	repelledActive = true

func PropagateRepel(enemyToPropagate: EnemyController):
	enemyToPropagate.DealTrueDamage(0, currentRepelledDistance, repelledDirection, currentRepelledDuration, enemyController)
	enemyController.enemyRepelled.repelledTimer = repelledTimer

func RepelledTimer(delta):
	if (repelledActive):
		if (repelledTimer > 0):
			repelledTimer -= delta
			enemyController.velocity = repelledSpeed * repelledDirection
		else:
			enemyController.velocity = Vector2.ZERO
			enemyController.enemyMovement.UnlockMovement()
			repelledActive = false
