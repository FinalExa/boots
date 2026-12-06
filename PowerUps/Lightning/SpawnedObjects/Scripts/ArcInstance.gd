class_name ArcInstance
extends Sprite2D

@export var lifeTime: float
@export var arcOffset: float
var ref: EnemyController
var enemy: EnemyController
var textureHeight: float

func _process(delta):
	if (lifeTime > 0):
		lifeTime -= delta
		Points()
		return
	queue_free()

func SetPoints(start: EnemyController, end: EnemyController):
	ref = start
	enemy = end
	textureHeight = texture.get_height()

func Points():
	if (ref != null && enemy != null):
		global_position = (ref.global_position + enemy.global_position) / 2
		scale = Vector2(1, (ref.global_position.distance_to(enemy.global_position)) / textureHeight)
		look_at(enemy.global_position)
		rotation_degrees += arcOffset
		return
	queue_free()
