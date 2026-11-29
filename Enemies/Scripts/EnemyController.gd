class_name EnemyController
extends CharacterBody2D

signal damaged
signal repelled

@export var enemyMovement: EnemyMovement
@export var enemyRepelled: EnemyRepelled
@export var enemyRotator: EnemyRotator
@export var enemyAttack: ExecuteAttack
@export var enemyHealth: EnemyHealth
@export var enemyStunned: EnemyStunned
@export var enemyEffects: EnemyEffects
@export var enemyShielded: EnemyShielded
@export var enemySprite: AnimatedSprite2D
@export var targetPointer: TargetPointer
@export var attackDistance: float
@export var damageImmunityDuration: float
@export var attachedObjects: Node2D
@export var allEnemyAttacks: Array[ExecuteAttack]

var playerRef: PlayerCharacter
var damageImmunityTimer: float
var repelledTimer: float
var repelledSpeed: float
var repelledDirection: Vector2
var repelledActive: bool
var damageImmunity: bool
var spawnerRef: ObjectSpawner

func _process(delta):
	ImmunityTimer(delta)

func _physics_process(_delta):
	move_and_slide()

func ReceiveDamage(damage: float, repelDistance: float, repelDirection: Vector2, repelTime: float, damageSource: Node):
	for i in enemyEffects.directDamageEffects.size():
		damage = enemyEffects.directDamageEffects[i].ConditionalEffect(damage)
	emit_signal("damaged", damage, damageSource)
	ForceStopAttacks()
	if (repelTime > 0):
		emit_signal("repelled")
		enemyRepelled.SetRepelled(repelDistance, repelDirection, repelTime)
	damageImmunityTimer = damageImmunityDuration
	damageImmunity = true

func DealTrueDamage(damage: float, repelDistance: float, repelDirection: Vector2, repelTime: float, damageSource: Node2D):
	emit_signal("damaged", damage, damageSource)
	ForceStopAttacks()
	if (repelTime > 0):
		emit_signal("repelled")
		enemyRepelled.SetRepelled(repelDistance, repelDirection, repelTime)

func ForceStopAttacks():
	for i in allEnemyAttacks.size():
		if (allEnemyAttacks[i].attackLaunched):
			allEnemyAttacks[i].ForceStartCooldown()

func ImmunityTimer(delta):
	if (damageImmunity):
		if (damageImmunityTimer > 0):
			damageImmunityTimer -= delta
		else:
			damageImmunity = false

func GetRotator():
	return enemyRotator

func SetSpawnerRef(receivedRef: ObjectSpawner):
	spawnerRef = receivedRef

func RemoveFromSpawner():
	if (spawnerRef != null):
		spawnerRef.ReceivedCallFromDeletedSpawnedObject(self)

func Death():
	enemyEffects.UnsetEffectsOverTime()
	enemyAttack.frameMaster.RemoveAttack(enemyAttack)
	queue_free()
