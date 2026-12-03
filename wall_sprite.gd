extends AnimatedSprite2D

#!!!BIG NOTE< MAKE IT SO THAT THE WALL BREAKS AWAY FROM PLAYER NO MATTER WHAT SIDE
#Also give wall physical collision lol

#Wall_destroyed does in fact start falsely
var wall_destroyed = false

#Plays destruction anim before signalling destruction, so anim plays before destruction
func _process(delta: float) -> void:
	var is_left = global_position.x < Globalxpos.player_x
	#^^Flips anim based off of player x_pos
	

	if (%WallArea.wall_health == 0):
		play("DestroyedWall")
		flip_h = is_left
		await animation_finished
		wall_destroyed = true
	#Ensures wall does not destroy when it is not destroyed, yk?
	else:
		play("NormWall")
		wall_destroyed = false
