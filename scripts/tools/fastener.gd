extends Tool
class_name Fastener

@export var cooldown: float = 0.2

var next_frame_screw: int = 0
var current_cooldown: float = 0.0

func screw_in(value: Vector2) -> void:
	if current_cooldown > 0:
		return
	
	if value.length() <= 0.5:
		return
	
	current_cooldown = cooldown
	next_frame_screw = 1

func screw_out(value: Vector2) -> void:
	if current_cooldown > 0:
		return
	
	if value.length() <= 0.5:
		return
	
	next_frame_screw = -1
	current_cooldown = cooldown

func update(player: PlayerMovement, delta: float) -> void:
	current_cooldown = maxf(current_cooldown - delta, 0.0)

	player.raycast.collision_mask = 0
	player.raycast.set_collision_mask_value(3, true)
	
	player.raycast.force_raycast_update()

	if player.raycast.is_colliding():
		var collider = player.raycast.get_collider()

		if collider is VehiclePartBolt:
			var bolt := collider as VehiclePartBolt

			bolt.highlighted = true
			bolt.screwed_in += next_frame_screw * 0.05
			
			next_frame_screw = 0

	player.raycast.collision_mask = 1 + 2
	player.raycast.force_raycast_update()
