class_name ArcInstance
extends Sprite2D

@export var lifeTime: float
@export var arcOffset: float
@export var damageOverTime: bool
var damage: float
var ref: EnemyController
var enemy: EnemyController
var textureHeight: float
var actualDamage: float

func _process(delta):
	if (lifeTime > 0):
		lifeTime -= delta
		Points(delta)
		return
	queue_free()

func SetPoints(start: EnemyController, end: EnemyController, damageToDeal: float):
	ref = start
	enemy = end
	textureHeight = texture.get_height()
	damage = damageToDeal
	if (!damageOverTime): DealDamage(0)

func DealDamage(delta):
	actualDamage = damage
	if (damageOverTime): actualDamage = damage * delta
	enemy.DealTrueDamage(actualDamage, 0, Vector2.ZERO, 0, self)
	if (damageOverTime): ref.DealTrueDamage(actualDamage, 0, Vector2.ZERO, 0, self)

func Points(delta):
	if (ref != null && enemy != null):
		global_position = (ref.global_position + enemy.global_position) / 2
		region_rect.size.y = ref.global_position.distance_to(enemy.global_position)
		look_at(enemy.global_position)
		rotation_degrees += arcOffset
		if (damageOverTime):
			DealDamage(delta)
		return
	queue_free()
