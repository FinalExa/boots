extends EnemyNode

func Evaluate(_delta):
	if (enemyController.enemyStunned.stunned):
		return NodeState.FAILURE
	return NodeState.SUCCESS
