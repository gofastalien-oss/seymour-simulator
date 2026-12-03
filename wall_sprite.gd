extends AnimatedSprite2D

#!!!BIG NOTE< MAKE IT SO THAT THE WALL BREAKS AWAY FROM PLAYER NO MATTER WHAT SIDE
#Also give wall physical collision lol

#Wall_destroyed does in fact start falsely
var wall_destroyed = false

#Plays destruction anim before signalling destruction, so anim plays before destruction
func _process(delta: float) -> void:
	print(%WallArea.wall_health)
	if (%WallArea.wall_health == 0):
		play("DestroyedWall")
		await animation_finished
		wall_destroyed = true
	#Ensures wall does not destroy when it is not destroyed, yk?
	else:
		play("NormWall")
		wall_destroyed = false
